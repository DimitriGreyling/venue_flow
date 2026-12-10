import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:venue_flow_app/features/venues/data/venue_repository.dart';
import 'package:venue_flow_app/features/venues/domain/venue_response.dart';
import 'package:venue_flow_app/features/venues/domain/venue_search_response.dart';

class VenueAutoComplete extends ConsumerStatefulWidget {
  const VenueAutoComplete({
    super.key,
    this.isDisabled = false,
    required this.onVenueSelected,
    this.disableClearButton = false,
    this.initialVenueId,
  });

  final bool isDisabled;
  final bool disableClearButton;
  final ValueChanged<VenueSearchResponse?> onVenueSelected;
  final String? initialVenueId;

  @override
  ConsumerState<VenueAutoComplete> createState() => _VenueAutoCompleteState();
}

class _VenueAutoCompleteState extends ConsumerState<VenueAutoComplete> {
  Timer? _debounceTimer;

  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);

  bool _hasSelectedVenue = false;

  FocusNode? _autocompleteFocusNode;

  Completer<Iterable<VenueSearchResponse>>? _pendingSearchCompleter;

  int _searchGeneration = 0;

  VenueSearchResponse? _pendingInitialVenue;

  @override
  void initState() {
    super.initState();
    if (widget.initialVenueId != null && widget.initialVenueId!.isNotEmpty) {
      _loadVenueById(widget.initialVenueId!);
    }
  }

  @override
  void dispose() {
    _cancelPendingSearch();
    _isLoading.dispose();

    super.dispose();
  }

  @override
  void didUpdateWidget(covariant VenueAutoComplete oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialVenueId != oldWidget.initialVenueId) {
      if (widget.initialVenueId != null && widget.initialVenueId!.isNotEmpty) {
        _loadVenueById(widget.initialVenueId!);
      }
    }
  }

  Future<void> _loadVenueById(String venueId) async {
    _cancelPendingSearch();
    _isLoading.value = true;

    try {
      final repo = ref.read(venueRepositoryProvider);
      final venue = await repo.getVenueDetailsById(venueId: venueId);

      if (!mounted || venue == null) return;

      _pendingInitialVenue = VenueSearchResponse(
        id: venue.id,
        description: venue.description,
        name: venue.name,
        venueType: venue.venueType,
      );

      _selectVenue(_pendingInitialVenue!);
    } catch (e) {
      debugPrint('Error loading customer by ID ($venueId): $e');
    } finally {
      if (mounted) {
        _isLoading.value = false;
      }
    }
  }

  void _cancelPendingSearch() {
    _searchGeneration++;

    _debounceTimer?.cancel();
    _debounceTimer = null;

    final completer = _pendingSearchCompleter;
    _pendingSearchCompleter = null;

    if (completer != null && !completer.isCompleted) {
      completer.complete(const Iterable<VenueSearchResponse>.empty());
    }

    _isLoading.value = false;
  }

  void _selectVenue(VenueSearchResponse venue) {
    _cancelPendingSearch();

    // Unfocus before changing the TextField to read-only.
    _autocompleteFocusNode?.unfocus();

    setState(() {
      _hasSelectedVenue = true;
    });

    widget.onVenueSelected(venue);
  }

  void _clearVenue({
    required TextEditingController controller,
    required FocusNode focusNode,
  }) {
    _cancelPendingSearch();

    // Unfocus before changing the field back to editable.
    focusNode.unfocus();

    controller.clear();

    setState(() {
      _hasSelectedVenue = false;
    });

    widget.onVenueSelected(null);

    // Restore focus after Flutter has rebuilt the editable field.
    if (!widget.isDisabled) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_hasSelectedVenue) {
          focusNode.requestFocus();
        }
      });
    }
  }

  Future<Iterable<VenueSearchResponse>> _searchVenues(String query) {
    _cancelPendingSearch();

    if (query.isEmpty || widget.isDisabled || _hasSelectedVenue) {
      return Future.value(const Iterable<VenueSearchResponse>.empty());
    }

    final generation = _searchGeneration;

    final completer = Completer<Iterable<VenueSearchResponse>>();

    _pendingSearchCompleter = completer;

    _isLoading.value = true;

    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      try {
        final repository = ref.read(venueRepositoryProvider);

        final venues = await repository.searchVenues(searchTerm: query);

        if (generation == _searchGeneration && !completer.isCompleted) {
          completer.complete(venues);
        }
      } catch (e) {
        debugPrint('Venue search error: $e');

        if (!completer.isCompleted) {
          completer.complete(const Iterable<VenueSearchResponse>.empty());
        }
      } finally {
        if (generation == _searchGeneration && mounted) {
          _pendingSearchCompleter = null;
          _isLoading.value = false;
        }
      }
    });

    return completer.future;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Autocomplete<VenueSearchResponse>(
      displayStringForOption: (venue) => venue.name ?? '',

      optionsBuilder: (textEditingValue) {
        return _searchVenues(textEditingValue.text.trim());
      },

      onSelected: _selectVenue,

      fieldViewBuilder:
          (context, textEditingController, focusNode, onFieldSubmitted) {
            _autocompleteFocusNode = focusNode;

            if (_pendingInitialVenue != null) {
              textEditingController.text = _pendingInitialVenue!.name ?? '';
              _pendingInitialVenue = null;
            }

            return TextField(
              controller: textEditingController,
              focusNode: focusNode,

              // Lock the field after a venue has been selected.
              readOnly: widget.isDisabled || _hasSelectedVenue,

              decoration: InputDecoration(
                labelText: _hasSelectedVenue
                    ? 'Venue selected'
                    : 'Search Venue',

                hintText: _hasSelectedVenue
                    ? 'Click the clear button to change venue'
                    : 'Start typing to search for a venue',

                border: const OutlineInputBorder(),

                filled: _hasSelectedVenue,
                fillColor: _hasSelectedVenue
                    ? colorScheme.surfaceContainerHighest
                    : null,

                prefixIcon: Icon(
                  _hasSelectedVenue ? Icons.store_outlined : Icons.search,
                ),

                suffixIcon: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: textEditingController,
                  builder: (context, value, _) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_hasSelectedVenue)
                          Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: Tooltip(
                              message:
                                  'Clear the selected venue to choose another',
                              child: Icon(
                                Icons.lock_outline,
                                size: 18,
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),

                        ValueListenableBuilder<bool>(
                          valueListenable: _isLoading,
                          builder: (context, isLoading, _) {
                            if (!isLoading) {
                              return const SizedBox.shrink();
                            }

                            return const Padding(
                              padding: EdgeInsets.all(12),
                              child: SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            );
                          },
                        ),

                        if (value.text.isNotEmpty)
                          IconButton(
                            tooltip: _hasSelectedVenue
                                ? 'Clear selection to choose another venue'
                                : 'Clear venue',
                            icon: const Icon(Icons.clear),
                            onPressed: widget.disableClearButton
                                ? null
                                : () {
                                    _clearVenue(
                                      controller: textEditingController,
                                      focusNode: focusNode,
                                    );
                                  },
                          ),
                      ],
                    );
                  },
                ),
              ),

              onSubmitted: (_) => onFieldSubmitted(),
            );
          },

      optionsViewBuilder: (context, onSelected, options) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(8),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 250, maxWidth: 400),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final venue = options.elementAt(index);

                  return ListTile(
                    title: Text(venue.name ?? ''),
                    onTap: () => onSelected(venue),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
