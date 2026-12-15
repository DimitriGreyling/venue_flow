import 'package:flutter/material.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:venue_flow_app/core/theme/app_theme.dart';
import 'package:venue_flow_app/core/widgets/venue_auto_complete.dart';
import 'package:venue_flow_app/features/invoice/data/invoice_controller.dart';
import 'package:venue_flow_app/features/invoice/domain/invoice_item.dart';
import 'package:venue_flow_app/features/invoice/domain/update_invoice_request.dart';
import 'package:venue_flow_app/features/invoice/presentation/widgets/invoice_line_items_editor.dart';
import '../../../../core/theme/theme_x.dart' show ThemeX;
import '../../../../core/widgets/customer_auto_complete.dart';
import '../../../customers/domain/customer.dart';
import '../../../venues/domain/venue_search_response.dart';
import '../../domain/invoice_detail_response.dart';

///
/// Dialog popup to add a invoice to a organization
///
class EditInvoiceDialog extends ConsumerStatefulWidget {
  const EditInvoiceDialog({super.key, required this.invoice});

  final InvoiceDetailResponse invoice;

  static Future<bool?> show(
    BuildContext context, {
    required InvoiceDetailResponse invoice,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => EditInvoiceDialog(invoice: invoice),
    );
  }

  @override
  ConsumerState<EditInvoiceDialog> createState() => _EditInvoiceDialogState();
}

class _EditInvoiceDialogState extends ConsumerState<EditInvoiceDialog>
    with TickerProviderStateMixin {
  //form keys
  final _customerFormKey = GlobalKey<FormState>();
  final _venueFormKey = GlobalKey<FormState>();
  final _invoiceDetailsKey = GlobalKey<FormState>();

  //Tab Controller for invoices
  late final TabController _tabController;

  bool _isSaving = false;

  Customer? _selectedCustomer;
  VenueSearchResponse? _selectedVenue;

  bool _isCustomerSelected = false;
  bool _isVenueSelected = false;

  //Invoice line items array
  List<InvoiceItem> _invoiceItems = [];

  //Text Controllers
  final _invoiceDescriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _invoiceItems = widget.invoice.items ?? [];

    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  ///
  /// Saves the invoice to the database
  ///
  Future<void> _save({
    required ColorScheme cs,
    required AppSemanticColors sem,
  }) async {
    try {
      print('Is saving $_isSaving');
      if (_isSaving) return;

      setState(() {
        _isSaving = true;
      });

      final isValid = _validateSelections(sem: sem, cs: cs);

      if (!_customerFormKey.currentState!.validate() ||
          !_invoiceDetailsKey.currentState!.validate() ||
          !isValid) {
        setState(() {
          _isSaving = false;
        });
        return;
      }

      final repo = ref.watch(invoiceControllerProvider.notifier);

      await repo.updateInvoice(
        request: UpdateInvoiceRequest(
          id: widget.invoice.id,
          invoiceNumber: widget.invoice.invoiceNumber,
          invoiceDate: widget.invoice.invoiceDate,
          totalAmount: widget.invoice.totalAmount,
          venueId: widget.invoice.venueId,
          customerId: widget.invoice.customerId,
          notes: widget.invoice.notes ?? '',
          createdAt: widget.invoice.createdAt,
          updatedAt: DateTime.now(),
          isDeleted: widget.invoice.isDeleted,
          createdByUserId: widget.invoice.createdByUserId,
          updatedByUserId: widget.invoice.updatedByUserId,
          invoiceStatus: widget.invoice.invoiceStatus ?? '',
        ),
        invoiceId: widget.invoice.id,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: sem.success,
          content: Text('Invoice updated successfully'),
        ),
      );

      Navigator.of(context).pop(true);
    } catch (e) {
      setState(() {
        _isSaving = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: cs.error,
          content: Text('An error occurred: $e'),
        ),
      );
    } finally {
      setState(() {
        _isSaving = false;
      });
    }
  }

  bool _validateSelections({
    required AppSemanticColors sem,
    required ColorScheme cs,
  }) {
    if (_selectedCustomer == null || _selectedCustomer!.userId.isEmpty) {
      _tabController.animateTo(0);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: cs.error,
          content: const Text('Please select a customer before continuing.'),
        ),
      );

      return false;
    }

    if (_selectedVenue == null || _selectedVenue!.id.isEmpty) {
      _tabController.animateTo(1);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: cs.error,
          content: const Text('Please select a venue before continuing.'),
        ),
      );

      return false;
    }

    return true;
  }

  String? _requiredValidator(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  void _onCustomerSelected(Customer? selectedCustomer) {
    if (selectedCustomer == null) {
      setState(() {
        _selectedCustomer = null;
        _isCustomerSelected = false;
      });
    } else {
      setState(() {
        _selectedCustomer = selectedCustomer;
        _isCustomerSelected = true;
      });
    }
  }

  void _onVenueSelected(VenueSearchResponse? selectedVenue) {
    if (selectedVenue == null) {
      setState(() {
        _selectedVenue = null;
        _isVenueSelected = false;
      });
    } else {
      setState(() {
        _selectedVenue = selectedVenue;
        _isVenueSelected = true;
      });
    }
  }

  void _onInvoiceItemsChanged(List<InvoiceItem> items) {
    setState(() {
      _invoiceItems = List<InvoiceItem>.from(items);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final cs = Theme.of(context).colorScheme;
    final sem = context.semantic;

    final textTheme = Theme.of(context).textTheme;

    final dialogWidth = screenSize.width > 800
        ? screenSize.width * 0.6
        : screenSize.width * 0.9;

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: SizedBox(
        width: dialogWidth,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: screenSize.height * 0.8),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dialog header.
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Create Invoice',
                        style: textTheme.headlineSmall,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      onPressed: _isSaving
                          ? null
                          : () => Navigator.of(context).pop(false),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                Text(
                  widget.invoice.invoiceNumber,
                  style: textTheme.bodyMedium?.copyWith(color: sem.textMuted),
                ),
                const SizedBox(height: 16),

                Flexible(
                  child: SingleChildScrollView(
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      alignment: Alignment.topCenter,
                      child: tabView(cs: cs, sem: sem),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Cancel
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(120, 44),
                      ),
                      onPressed: _isSaving
                          ? null
                          : () => Navigator.of(context).pop(false),
                      child: const Text('Cancel'),
                    ),

                    const SizedBox(width: 12),

                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(120, 44),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                      ),
                      onPressed: _isSaving
                          ? null
                          : () => _save(cs: cs, sem: sem),
                      child: _isSaving
                          ? SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: cs.onPrimary,
                              ),
                            )
                          : const Text('Save changes'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget tabView({required ColorScheme cs, required AppSemanticColors sem}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),

        IgnorePointer(
          ignoring: _isSaving,
          child: Opacity(
            opacity: _isSaving ? 0.5 : 1,
            child: TabBar(
              controller: _tabController,
              tabAlignment: TabAlignment.start,
              isScrollable: true,
              tabs: const [
                Tab(icon: Icon(Mdi.accountOutline), text: 'Customer'),
                Tab(icon: Icon(Mdi.storeOutline), text: 'Venue'),
                Tab(
                  icon: Icon(Icons.contact_phone_outlined),
                  text: 'Invoice Details',
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.5,

          // IndexedStack keeps every form mounted. This is important because
          // _validateAllTabs() must validate forms on inactive tabs as well.
          child: AnimatedBuilder(
            animation: _tabController,
            builder: (context, child) {
              return IndexedStack(
                index: _tabController.index,
                children: [
                  _buildCustomerTab(cs: cs, sem: sem),
                  _buildVenueTab(cs: cs, sem: sem),
                  _buildInvoiceDetails(cs: cs, sem: sem),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVenueTab({
    required ColorScheme cs,
    required AppSemanticColors sem,
  }) {
    final venue = _selectedVenue;
    final hasSelectedVenue = venue != null && _isVenueSelected;

    return Form(
      key: _venueFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VenueAutoComplete(
            onVenueSelected: _onVenueSelected,
            isDisabled: _isSaving || _isVenueSelected,
            initialVenueId: widget.invoice.venueId,
          ),

          if (hasSelectedVenue) ...[
            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cs.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Mdi.storeOutline, size: 20, color: cs.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Selected Venue',
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Icon(Icons.check_circle, size: 18, color: sem.success),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _buildVenueDetail(
                    cs: cs,
                    label: 'Venue name',
                    value: venue.name,
                  ),

                  const SizedBox(height: 12),

                  _buildVenueDetail(
                    cs: cs,
                    label: 'Description',
                    value: venue.description,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildVenueDetail({
    required ColorScheme cs,
    required String label,
    required String? value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant),
        ),
        const SizedBox(height: 4),
        Text(
          value?.trim().isNotEmpty == true ? value! : 'Not provided',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: cs.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildCustomerTab({
    required ColorScheme cs,
    required AppSemanticColors sem,
  }) {
    final customer = _selectedCustomer;
    final hasSelectedCustomer = customer != null && _isCustomerSelected;

    return Form(
      key: _customerFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomerAutoComplete(
            initialCustomerId: widget.invoice.customerId,
            onCustomerSelected: _onCustomerSelected,
            isDisabled: _isSaving || _isCustomerSelected,
          ),

          if (hasSelectedCustomer) ...[
            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cs.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Mdi.accountOutline, size: 20, color: cs.primary),
                      const SizedBox(width: 8),

                      Expanded(
                        child: Text(
                          'Selected Customer',
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),

                      Icon(Icons.check_circle, size: 18, color: sem.success),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _buildVenueDetail(
                    cs: cs,
                    label: 'Customer name',
                    value: '${customer.firstName} ${customer.lastName}',
                  ),

                  const SizedBox(height: 12),

                  _buildVenueDetail(
                    cs: cs,
                    label: 'Email address',
                    value: customer.email,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInvoiceDetails({
    required ColorScheme cs,
    required AppSemanticColors sem,
  }) {
    return Form(
      key: _invoiceDetailsKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              enabled: !_isSaving,
              controller: _invoiceDescriptionController,
              decoration: const InputDecoration(
                labelText: 'Invoice description',
                hintText: 'Enter a description for this invoice',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description_outlined),
              ),
              validator: (value) =>
                  _requiredValidator(value, 'Invoice description'),
            ),
            const SizedBox(height: 24),
            InvoiceLineItemsEditor(
              onChanged: _onInvoiceItemsChanged,
              currencySymbol: 'R',
              initialInvoices: _invoiceItems,
            ),
          ],
        ),
      ),
    );
  }
}
