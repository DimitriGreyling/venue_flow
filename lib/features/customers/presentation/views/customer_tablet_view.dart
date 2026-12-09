import 'dart:async';

import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

import '../../../../core/domain/paged_response.dart';
import '../../../../core/theme/theme_x.dart';
import '../../../../core/utils/utils_helper.dart';
import '../../../../core/widgets/side_nav.dart';
import '../../../../core/widgets/top_bar.dart';
import '../../domain/member_response.dart';
import '../customer_controller.dart';
import '../customer_data_table.dart';
import '../dialogs/add_customer_dialog.dart';

class CustomerTabletView extends ConsumerStatefulWidget {
  const CustomerTabletView({super.key});

  @override
  ConsumerState<CustomerTabletView> createState() => _CustomerTabletViewState();
}

class _CustomerTabletViewState extends ConsumerState<CustomerTabletView> {
  TextEditingController _searchTermController = TextEditingController();
  Timer? _debounce;

  bool isLoading = true;
  PagedResponse<MemberResponse> customers = PagedResponse(
    items: [],
    totalCount: 0,
    page: 1,
    pageSize: 1,
    totalPages: 1,
  );

  int pageNumber = 1;

  List<DataColumn> columns = [
    DataColumn(label: Text('Name')),
    DataColumn(label: Text('Email')),
    DataColumn(label: Text('Status')),
    DataColumn(label: Text('')),
  ];

  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _fetchCustomers();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchTermController.dispose();

    super.dispose();
  }

  Future<void> _fetchCustomers() async {
    if (!mounted) return;

    final requestId = ++_requestId;

    setState(() {
      isLoading = true;
    });

    try {
      final repository = ref.watch(customerControllerProvider.notifier);

      final result = await repository.getMembersForOrg(
        page: pageNumber,
        pageSize: UtilsHelper.pageSize,
        searchTerm: _searchTermController.text.trim(),
      );

      setState(() {
        customers = result;
        isLoading = false; // Turn off loading when data arrives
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

    ref.invalidate(customerControllerProvider);
    ref.invalidate(customerDetailsProvider);

    await _fetchCustomers();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();

    _debounce = Timer(UtilsHelper.debounceDuration, () {
      if (!mounted) return;

      pageNumber = 1;
      _fetchCustomers();
    });
  }

  void _clearSearch() {
    _debounce?.cancel();

    _searchTermController.clear();

    pageNumber = 1;

    _fetchCustomers();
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
        child: SideNav(activePath: '/customers'),
      ),
      body: LayoutBuilder(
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
                          labelText: 'Search members',
                          hintText: 'Enter a name or email address',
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
                          tooltip: 'Add customer',
                          onPressed: () async {
                            await AddCustomerDialog.show(context);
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
                child: CustomerDataTable(
                  columns: columns,
                  customers: customers,
                  constraints: constraints,
                  isLoading: isLoading,
                  requiresRefresh: (value) {
                    _refresh();
                  },
                  onPageChanged: (page) {
                    pageNumber = page;
                    _fetchCustomers();
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
