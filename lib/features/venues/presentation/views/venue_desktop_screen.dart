import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:venue_flow_app/core/utils/utils_helper.dart';
import 'package:venue_flow_app/core/widgets/top_bar.dart';
import 'package:venue_flow_app/features/venues/data/venues_controller.dart';
import 'package:venue_flow_app/features/venues/domain/venue_id_response.dart';
import 'package:venue_flow_app/features/venues/presentation/venue_data_table.dart';
import '../../../../core/domain/paged_response.dart';
import '../../../../core/theme/theme_x.dart';
import '../../../../core/widgets/side_nav.dart';
import '../dialogs/add_venue_dialog.dart';

class VenueDesktopScreen extends ConsumerStatefulWidget {
  const VenueDesktopScreen({super.key});

  @override
  ConsumerState<VenueDesktopScreen> createState() => _VenueDesktopScreenState();
}

class _VenueDesktopScreenState extends ConsumerState<VenueDesktopScreen> {
  TextEditingController _searchTermController = TextEditingController();
  Timer? _debounce;

  bool isLoading = true;
  PagedResponse<VenueIdResponse> venues = PagedResponse(
    items: [],
    totalCount: 0,
    page: 1,
    pageSize: 1,
    totalPages: 1,
  );

  int pageNumber = 1;

  List<DataColumn> columns = [
    DataColumn(label: Text('Name')),
    DataColumn(label: Text('Type')),
    DataColumn(label: Text('Contact')),
    DataColumn(label: Text('Capacity')),
    DataColumn(label: Text('')),
  ];

  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _fetchVenues();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchTermController.dispose();

    super.dispose();
  }

  Future<void> _fetchVenues() async {
    if (!mounted) return;

    final requestId = ++_requestId;

    setState(() {
      isLoading = true;
    });

    try {
      final repository = ref.read(venuesControllerProvider.notifier);

      final result = await repository.getVenuesForOrganization(
        page: pageNumber,
        pageSize: UtilsHelper.pageSize,
        searchTerm: _searchTermController.text.trim(),
      );

      // Ignore outdated requests.
      if (!mounted || requestId != _requestId) return;

      setState(() {
        venues = result;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted || requestId != _requestId) return;

      setState(() {
        isLoading = false;
      });

      rethrow;
    }
  }

  Future<void> _refresh() async {
    if (!mounted) return;

    _debounce?.cancel();

    ref.invalidate(venuesControllerProvider);
    ref.invalidate(venueDetailsProvider);

    await _fetchVenues();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();

    _debounce = Timer(UtilsHelper.debounceDuration, () {
      if (!mounted) return;

      pageNumber = 1;
      _fetchVenues();
    });
  }

  void _clearSearch() {
    _debounce?.cancel();

    _searchTermController.clear();

    pageNumber = 1;

    _fetchVenues();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sem = context.semantic;
    const _wideBreakpoint = 1000.0;
    final wide = MediaQuery.of(context).size.width >= _wideBreakpoint;

    return Scaffold(
      drawer: Drawer(
        width: 240,
        backgroundColor: cs.surface,
        child: SideNav(activePath: '/venues'),
      ),
      body: SafeArea(
        child: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                children: [
                  TopBar(wide: wide),
                  Padding(
                    padding: EdgeInsets.only(top: 16, left: 16, right: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _searchTermController,
                            decoration: InputDecoration(
                              labelText: 'Search venues',
                              hintText: 'Enter a name',
                              border: const OutlineInputBorder(),
                              prefixIcon: const Icon(Icons.search),
                              suffixIcon: _searchTermController.text.isNotEmpty
                                  ? IconButton(
                                      tooltip: 'Clear search',
                                      onPressed: _clearSearch,
                                      icon: const Icon(Icons.close),
                                    )
                                  : null,
                            ),
                            onChanged: (value) {
                              setState(() {});

                              _onSearchChanged(value);
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        Material(
                          elevation: 2,
                          borderRadius: BorderRadius.circular(50),
                          child: CircleAvatar(
                            backgroundColor: cs.primary,
                            child: IconButton(
                              onPressed: () async {
                                await AddVenueDialog.show(context);
                                _refresh();
                              },
                              icon: Icon(
                                Mdi.accountPlusOutline,
                                color: cs.onPrimary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Material(
                          elevation: 2,
                          borderRadius: BorderRadius.circular(50),
                          child: CircleAvatar(
                            backgroundColor: cs.surfaceContainerHighest,
                            child: IconButton(
                              tooltip: 'Refresh customers',
                              onPressed: _refresh,
                              icon: Icon(
                                Mdi.refresh,
                                color: cs.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: VenueDataTable(
                      columns: columns,
                      venues: venues,
                      constraints: constraints,
                      isLoading: isLoading,
                      onPageChanged: (page) {
                        pageNumber = page;
                        _fetchVenues();
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
