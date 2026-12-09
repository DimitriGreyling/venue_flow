import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:venue_flow_app/core/theme/app_theme.dart';
import 'package:venue_flow_app/features/customers/presentation/customer_controller.dart';
import 'package:venue_flow_app/features/invoice/data/invoice_controller.dart';
import '../../../../core/theme/theme_x.dart';
import '../../domain/invoice_detail_response.dart';

///
/// Dialog popup for confirming to remove a customer from a organization
///
class DeleteInvoiceDialog extends ConsumerStatefulWidget {
  const DeleteInvoiceDialog({super.key, required this.invoice});

  final InvoiceDetailResponse invoice;

  static Future<bool?> show(
    BuildContext context,
    InvoiceDetailResponse invoice,
  ) {
    return showDialog<bool>(
      context: context,
      builder: (_) => DeleteInvoiceDialog(invoice: invoice),
    );
  }

  @override
  ConsumerState<DeleteInvoiceDialog> createState() =>
      _DeleteInvoiceDialogState();
}

class _DeleteInvoiceDialogState extends ConsumerState<DeleteInvoiceDialog> {
  bool _isSaving = false;

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _remove({
    required ColorScheme cs,
    required AppSemanticColors sem,
  }) async {
    try {
      if (_isSaving) return;

      setState(() {
        _isSaving = true;
      });

      final repo = ref.watch(invoiceControllerProvider.notifier);

      await repo.removeInvoice(invoiceId: widget.invoice.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: sem.success,
          content: Text('Invoice removed successfully'),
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

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final sem = context.semantic;
    final textTheme = theme.textTheme;

    // Keep the confirmation dialog compact on desktop
    // while allowing it to fit smaller screens.
    final dialogWidth = (screenSize.width - 32).clamp(0.0, 520.0).toDouble();

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 520,
          maxHeight: screenSize.height * 0.85,
        ),
        child: SizedBox(
          width: dialogWidth,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // -----------------------------------------------------------
                // Header
                // -----------------------------------------------------------

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Remove Invoice',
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

                Text(
                  widget.invoice.invoiceNumber,
                  style: textTheme.bodyMedium?.copyWith(color: sem.textMuted),
                ),

                const SizedBox(height: 24),

                // -----------------------------------------------------------
                // Confirmation message
                // -----------------------------------------------------------
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: cs.error,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Are you sure you want to remove '
                        '"${widget.invoice.invoiceNumber}" from this organization? '
                        'This action cannot be undone.',
                        style: textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // -----------------------------------------------------------
                // Footer
                // -----------------------------------------------------------
                Divider(height: 1, color: sem.borderSubtle),

                const SizedBox(height: 16),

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

                    // Destructive action
                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(110, 44),
                        backgroundColor: cs.error,
                        foregroundColor: cs.onError,
                      ),
                      onPressed: _isSaving
                          ? null
                          : () => _remove(cs: cs, sem: sem),
                      child: _isSaving
                          ? SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: cs.onError,
                              ),
                            )
                          : const Text('Remove'),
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
}
