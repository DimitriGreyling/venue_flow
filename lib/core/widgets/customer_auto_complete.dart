import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/customers/data/customer_repository.dart';
import '../../features/customers/domain/customer.dart';

class CustomerAutoComplete extends ConsumerStatefulWidget {
  const CustomerAutoComplete({
    super.key,
    this.isDisabled = false,
    required this.onCustomerSelected,
    this.disableClearButton = false,
    this.initialCustomerId,
  });

  final bool isDisabled;
  final bool disableClearButton;
  final ValueChanged<Customer?> onCustomerSelected;
  final String? initialCustomerId;

  @override
  ConsumerState<CustomerAutoComplete> createState() =>
      _CustomerAutoCompleteState();
}

class _CustomerAutoCompleteState extends ConsumerState<CustomerAutoComplete> {
  Timer? _debounceTimer;

  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);

  bool _hasSelectedCustomer = false;

  FocusNode? _autocompleteFocusNode;

  Completer<Iterable<Customer>>? _pendingSearchCompleter;

  int _searchGeneration = 0;

  Customer? _pendingInitialCustomer;

  @override
  void initState() {
    super.initState();
    if (widget.initialCustomerId != null &&
        widget.initialCustomerId!.isNotEmpty) {
      _loadCustomerById(widget.initialCustomerId!);
    }
  }

  @override
  void dispose() {
    _cancelPendingSearch();
    _isLoading.dispose();

    super.dispose();
  }

  @override
  void didUpdateWidget(covariant CustomerAutoComplete oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCustomerId != oldWidget.initialCustomerId) {
      if (widget.initialCustomerId != null &&
          widget.initialCustomerId!.isNotEmpty) {
        _loadCustomerById(widget.initialCustomerId!);
      }
    }
  }

  Future<void> _loadCustomerById(String customerId) async {
    _cancelPendingSearch();
    _isLoading.value = true;

    try {
      final repository = ref.read(customerRepositoryProvider);
      final customer = await repository.getMemberDetailsById(customerId);

      if (!mounted || customer == null) return;

      _pendingInitialCustomer = customer;

      _selectCustomer(customer);
    } catch (e) {
      debugPrint('Error loading customer by ID ($customerId): $e');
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
      completer.complete(const Iterable<Customer>.empty());
    }

    _isLoading.value = false;
  }

  void _selectCustomer(Customer customer) {
    _cancelPendingSearch();

    // Unfocus before changing the TextField to read-only.
    _autocompleteFocusNode?.unfocus();

    setState(() {
      _hasSelectedCustomer = true;
    });

    debugPrint('Selected: ${customer.fullName} ${customer.userId}');

    widget.onCustomerSelected(customer);
  }

  void _clearCustomer({
    required TextEditingController controller,
    required FocusNode focusNode,
  }) {
    _cancelPendingSearch();

    // Unfocus before changing the field back to editable.
    focusNode.unfocus();

    controller.clear();

    setState(() {
      _hasSelectedCustomer = false;
    });

    widget.onCustomerSelected(null);

    // Restore focus after Flutter has rebuilt the editable field.
    if (!widget.isDisabled) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_hasSelectedCustomer) {
          focusNode.requestFocus();
        }
      });
    }
  }

  Future<Iterable<Customer>> _searchCustomers(String query) {
    _cancelPendingSearch();

    if (query.isEmpty || widget.isDisabled || _hasSelectedCustomer) {
      return Future.value(const Iterable<Customer>.empty());
    }

    final generation = _searchGeneration;

    final completer = Completer<Iterable<Customer>>();

    _pendingSearchCompleter = completer;

    _isLoading.value = true;

    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      try {
        final repository = ref.read(customerRepositoryProvider);

        final customers = await repository.searchCustomers(searchTerm: query);

        if (generation == _searchGeneration && !completer.isCompleted) {
          completer.complete(customers);
        }
      } catch (e) {
        debugPrint('Customer search error: $e');

        if (!completer.isCompleted) {
          completer.complete(const Iterable<Customer>.empty());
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

    return Autocomplete<Customer>(
      displayStringForOption: (Customer customer) => customer.fullName,

      optionsBuilder: (TextEditingValue textEditingValue) {
        return _searchCustomers(textEditingValue.text.trim());
      },

      onSelected: _selectCustomer,

      fieldViewBuilder:
          (context, textEditingController, focusNode, onFieldSubmitted) {
            _autocompleteFocusNode = focusNode;

            if (_pendingInitialCustomer != null) {
              textEditingController.text = _pendingInitialCustomer!.fullName;
              _pendingInitialCustomer = null;
            }

            return TextField(
              controller: textEditingController,
              focusNode: focusNode,

              // Lock the field after a customer has been selected.
              readOnly: widget.isDisabled || _hasSelectedCustomer,

              decoration: InputDecoration(
                labelText: _hasSelectedCustomer
                    ? 'Customer selected'
                    : 'Search Customer',

                hintText: _hasSelectedCustomer
                    ? 'Click the clear button to change customer'
                    : 'Start typing to search for a customer',

                border: const OutlineInputBorder(),

                filled: _hasSelectedCustomer,
                fillColor: _hasSelectedCustomer
                    ? colorScheme.surfaceContainerHighest
                    : null,

                prefixIcon: Icon(
                  _hasSelectedCustomer ? Icons.person_outline : Icons.search,
                ),

                suffixIcon: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: textEditingController,
                  builder: (context, value, _) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_hasSelectedCustomer)
                          Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: Tooltip(
                              message:
                                  'Clear the selected customer to choose another',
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
                            tooltip: _hasSelectedCustomer
                                ? 'Clear selection to choose another customer'
                                : 'Clear customer',
                            icon: const Icon(Icons.clear),
                            onPressed: widget.disableClearButton
                                ? null
                                : () {
                                    _clearCustomer(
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
                  final customer = options.elementAt(index);

                  return ListTile(
                    leading: const Icon(Icons.person_outline),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(customer.fullName),
                        Text(
                          customer.email ?? '',
                          style: TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                    onTap: () => onSelected(customer),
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
