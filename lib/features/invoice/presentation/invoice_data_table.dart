import 'package:flutter/material.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:venue_flow_app/core/utils/utils_helper.dart';
import 'package:venue_flow_app/features/invoice/data/invoice_controller.dart';
import 'package:venue_flow_app/features/invoice/domain/invoice_detail_response.dart';
import 'package:venue_flow_app/features/invoice/domain/list_invoice_response.dart';
import 'package:venue_flow_app/features/invoice/presentation/dialogs/delete_invoice_dialog.dart';
import 'package:venue_flow_app/features/invoice/presentation/dialogs/edit_invoice_dialog.dart';
import '../../../core/domain/paged_response.dart';

class InvoiceDataTable extends ConsumerStatefulWidget {
  const InvoiceDataTable({
    super.key,
    required this.columns,
    required this.invoices,
    required this.constraints,
    required this.isLoading,
    required this.onPageChanged,
    this.requiresRefresh,
  });

  final List<DataColumn> columns;
  final PagedResponse<ListInvoiceResponse> invoices;
  final BoxConstraints constraints;
  final bool isLoading;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<bool>? requiresRefresh;

  @override
  ConsumerState<InvoiceDataTable> createState() => _InvoiceDataTableState();
}

class _InvoiceDataTableState extends ConsumerState<InvoiceDataTable> {
  final invoiceDetailsProvider =
      FutureProvider.family<InvoiceDetailResponse, String>((
        ref,
        invoiceId,
      ) async {
        final controller = ref.read(invoiceControllerProvider.notifier);

        return controller.getInvoiceDetail(invoiceId: invoiceId);
      });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return SizedBox(
      height: widget.constraints.maxHeight * 0.8,
      width: widget.constraints.maxWidth,
      child: Container(
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              // Extremely soft shadow
              blurRadius: 10,
              // Makes the shadow smooth
              spreadRadius: 0,
              // Prevents it from looking harsh
              offset: const Offset(0, 4), // Pushes the shadow down slightly
            ),
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minWidth: widget.constraints.maxWidth,
                    ),
                    child: DataTable(
                      columns: widget.columns,
                      rows: widget.isLoading
                          ? _buildLoadingRows(cs)
                          : widget.invoices.items.map((customer) {
                              return buildAsyncDataRow<InvoiceDetailResponse>(
                                cs: cs,
                                value: ref.watch(
                                  invoiceDetailsProvider(customer.invoiceId),
                                ),
                                cellCount: widget.columns.length,
                                buildCells: (invoice) => [
                                  DataCell(Text(invoice.invoiceNumber)),
                                  DataCell(
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        invoice.customerEmail ?? '',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            const TextStyle(), // Keep your other styles here if needed
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        invoice.sentBy ?? '',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            const TextStyle(), // Keep your other styles here if needed
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      DateFormat(
                                        UtilsHelper.dateFormat,
                                      ).format(invoice.invoiceDate),
                                    ),
                                  ),
                                  DataCell(
                                    Text('R ${invoice.totalAmount.toString()}'),
                                  ),
                                  DataCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          onPressed: () async {
                                            await EditInvoiceDialog.show(
                                              context,
                                              invoice: invoice,
                                            );

                                            if (!mounted) return;

                                            widget.requiresRefresh?.call(true);

                                            ref.invalidate(
                                              invoiceDetailsProvider(
                                                invoice.id,
                                              ),
                                            );
                                          },
                                          tooltip:
                                              'Edit ${invoice.invoiceNumber}',
                                          icon: Icon(
                                            Mdi.pencil,
                                            color: cs.secondary,
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: () async {
                                            await DeleteInvoiceDialog.show(
                                              context,
                                              invoice,
                                            );

                                            if (!mounted) return;

                                            widget.requiresRefresh?.call(true);

                                            ref.invalidate(
                                              invoiceDetailsProvider(
                                                invoice.id,
                                              ),
                                            );
                                          },
                                          tooltip:
                                              'Remove ${invoice.invoiceNumber}',
                                          icon: Icon(
                                            Mdi.delete,
                                            color: cs.error,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                    ),
                  ),
                ),
              ),
            ),
            const Divider(height: 1),
            _buildPaginationControls(cs),
          ],
        ),
      ),
    );
  }

  List<DataRow> _buildLoadingRows(ColorScheme cs) {
    return List.generate(
      widget.invoices.pageSize.clamp(1, 5),
      (_) => DataRow(
        cells: List.generate(
          widget.columns.length,
          (_) => DataCell(
            Skeletonizer(
              enabled: true,
              effect: ShimmerEffect(
                baseColor: cs.surfaceContainer,
                highlightColor: cs.surfaceContainerLow,
              ),
              child: const Text('Loading placeholder'),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaginationControls(ColorScheme cs) {
    final result = widget.invoices;
    final page = result.page;
    final pageSize = result.pageSize;
    final totalCount = result.totalCount;
    final totalPages = result.totalPages;

    final start = totalCount == 0 ? 0 : (page - 1) * pageSize + 1;
    final end = (page * pageSize).clamp(0, totalCount);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '$start–$end of $totalCount members',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          IconButton(
            tooltip: 'Previous page',
            onPressed: !widget.isLoading && page > 1
                ? () => widget.onPageChanged(page - 1)
                : null,
            icon: const Icon(Icons.chevron_left),
          ),
          Text(
            '${totalPages == 0 ? 0 : page} / $totalPages',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          IconButton(
            tooltip: 'Next page',
            onPressed: !widget.isLoading && page < totalPages
                ? () => widget.onPageChanged(page + 1)
                : null,
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }

  DataRow buildAsyncDataRow<T>({
    required AsyncValue<T> value,
    required int cellCount,
    required List<DataCell> Function(T data) buildCells,
    required ColorScheme cs,
  }) {
    return value.when(
      loading: () => DataRow(
        cells: List.generate(
          cellCount,
          (_) => DataCell(
            Skeletonizer(
              enabled: true,
              effect: ShimmerEffect(
                baseColor: cs.surfaceContainerLow,
                highlightColor: cs.surface,
              ),
              child: const Text('Loading placeholder'),
            ),
          ),
        ),
      ),
      error: (error, stackTrace) => DataRow(
        cells: List.generate(
          cellCount,
          (index) => DataCell(Text(index == 0 ? 'Failed to load' : '-')),
        ),
      ),
      data: (data) => DataRow(cells: buildCells(data)),
    );
  }
}
