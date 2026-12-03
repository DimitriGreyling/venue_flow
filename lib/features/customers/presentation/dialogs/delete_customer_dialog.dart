import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:venue_flow_app/core/theme/app_theme.dart';
import 'package:venue_flow_app/features/customers/domain/register_customer.dart';
import 'package:venue_flow_app/features/customers/presentation/customer_controller.dart';
import '../../../../core/theme/theme_x.dart';
import '../../../../core/widgets/customer_auto_complete.dart';
import '../../domain/member_response.dart';
import '../../domain/customer.dart';
import '../../domain/link_customer_to_org.dart';

///
/// Dialog popup for confirming to remove a customer from a organization
///
class DeleteCustomerDialog extends ConsumerStatefulWidget {
  const DeleteCustomerDialog({super.key, required this.customer});

  final Customer customer;

  static Future<bool?> show(BuildContext context, Customer customer) {
    return showDialog<bool>(
      context: context,
      builder: (_) => DeleteCustomerDialog(customer: customer),
    );
  }

  @override
  ConsumerState<DeleteCustomerDialog> createState() =>
      _DeleteCustomerDialogState();
}

class _DeleteCustomerDialogState extends ConsumerState<DeleteCustomerDialog> {
  bool _isSaving = false;

  Customer? _selectedCustomer;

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

      final repo = ref.watch(customerControllerProvider.notifier);

      await repo.removeCustomer(widget.customer.userId);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: sem.success,
          content: Text('Customer removed successfully'),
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
                Text('Remove Customer', style: textTheme.headlineSmall),
                const SizedBox(height: 16),

                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Text(
                          'Are you sure you want to remove the customer "${widget.customer.fullName}" from the organization? This action cannot be undone.',
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     ElevatedButton(
                //       style: ElevatedButton.styleFrom(
                //         backgroundColor: cs.error,
                //         foregroundColor: cs.onError,
                //       ),
                //       onPressed: _isSaving
                //           ? null
                //           : () => Navigator.of(context).pop(false),
                //       child: const Text('Cancel'),
                //     ),
                //     ElevatedButton(
                //       style: ElevatedButton.styleFrom(
                //         backgroundColor: cs.primary,
                //         foregroundColor: cs.onPrimary,
                //       ),
                //       onPressed: _isSaving
                //           ? null
                //           : () => _remove(cs: cs, sem: sem),
                //       child: _isSaving
                //           ? const SizedBox(
                //               width: 16,
                //               height: 16,
                //               child: CircularProgressIndicator(strokeWidth: 2),
                //             )
                //           : const Text('Save'),
                //     ),
                //   ],
                // ),

                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     ElevatedButton(
                //       style: ElevatedButton.styleFrom(
                //         backgroundColor: Colors.transparent,
                //         // Removes solid background
                //         shadowColor: Colors.transparent,
                //         // Removes shadow elevation
                //         side: BorderSide(color: cs.error, width: 1.5),
                //         // Adds outline
                //         foregroundColor: cs.onError, // Text colour
                //       ),
                //       onPressed: _isSaving
                //           ? null
                //           : () => Navigator.of(context).pop(false),
                //       child: Text('Cancel', style: TextStyle(color: cs.error)),
                //     ),
                //     ElevatedButton(
                //       style: ElevatedButton.styleFrom(
                //         backgroundColor: Colors.transparent,
                //         // Removes solid background
                //         shadowColor: Colors.transparent,
                //         // Removes shadow elevation
                //         side: BorderSide(color: cs.primary, width: 1.5),
                //         // Adds outline
                //         foregroundColor: cs.onPrimary, // Text colour
                //       ),
                //       onPressed: _isSaving
                //           ? null
                //           : () => _remove(cs: cs, sem: sem),
                //       child: _isSaving
                //           ? const SizedBox(
                //         width: 16,
                //         height: 16,
                //         child: CircularProgressIndicator(strokeWidth: 2),
                //       )
                //           : Text('Remove',style: TextStyle(color: cs.primary)),
                //     ),
                //   ],
                // ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: FilledButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            Theme.of(context).colorScheme.tertiary,
                          ),
                        ),
                        onPressed: _isSaving
                            ? null
                            : () => Navigator.of(context).pop(false),
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: cs.onTertiary),
                        ),
                      ),
                    ),
                    Spacer(),
                    Expanded(
                      child: FilledButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        onPressed: _isSaving
                            ? null
                            : () => Navigator.of(context).pop(false),
                        child: _isSaving
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                'Add',
                                style: TextStyle(color: cs.onPrimary),
                              ),
                      ),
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
