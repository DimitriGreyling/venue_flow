import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:venue_flow_app/core/theme/app_theme.dart';
import 'package:venue_flow_app/features/customers/domain/register_customer.dart';
import 'package:venue_flow_app/features/customers/presentation/customer_controller.dart';
import '../../../../core/theme/theme_x.dart';
import '../../../../core/widgets/customer_auto_complete.dart';
import '../../data/form_controller.dart';
import '../../domain/form_list_item.dart';

///
/// Dialog popup for confirming to remove a customer from a organization
///
class DeleteFormDialog extends ConsumerStatefulWidget {
  const DeleteFormDialog({super.key, required this.formListItem});

  final FormListItem formListItem;

  static Future<bool?> show(BuildContext context, FormListItem formListItem) {
    return showDialog<bool>(
      barrierDismissible: false,
      context: context,
      builder: (_) => DeleteFormDialog(formListItem: formListItem),
    );
  }

  @override
  ConsumerState<DeleteFormDialog> createState() => _DeleteCustomerDialogState();
}

class _DeleteCustomerDialogState extends ConsumerState<DeleteFormDialog> {
  bool _isSaving = false;

  FormListItem? _selectedCustomer;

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

      final repo = ref.watch(formControllerProvider.notifier);

      await repo.deleteForm(formId: widget.formListItem.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: sem.success,
          content: Text('Form removed successfully'),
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
  // Widget build(BuildContext context) {
  //   final screenSize = MediaQuery.sizeOf(context);
  //   final cs = Theme.of(context).colorScheme;
  //   final sem = context.semantic;
  //   final textTheme = Theme.of(context).textTheme;
  //
  //   final dialogWidth = screenSize.width > 800
  //       ? screenSize.width * 0.6
  //       : screenSize.width * 0.9;
  //
  //   return Dialog(
  //     insetPadding: const EdgeInsets.all(16),
  //     child: SizedBox(
  //       width: dialogWidth,
  //       child: ConstrainedBox(
  //         constraints: BoxConstraints(maxHeight: screenSize.height * 0.8),
  //         child: Padding(
  //           padding: const EdgeInsets.all(16),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Row(
  //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                 children: [
  //                   Text('Remove Form', style: textTheme.headlineSmall),
  //                   IconButton(
  //                     tooltip: 'Close remove form',
  //                     onPressed: () {
  //                       Navigator.of(context).pop();
  //                     },
  //                     icon: Icon(Icons.close, color: cs.error),
  //                   ),
  //                 ],
  //               ),
  //               const SizedBox(height: 16),
  //
  //               Flexible(
  //                 child: SingleChildScrollView(
  //                   child: Column(
  //                     children: [
  //                       Text(
  //                         'Are you sure you want to remove the form "${widget.formListItem.name}" from the organization? This action cannot be undone.',
  //                         style: textTheme.bodyMedium,
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //
  //               const SizedBox(height: 16),
  //
  //               Row(
  //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                 children: [
  //                   ElevatedButton(
  //                     style: ElevatedButton.styleFrom(
  //                       backgroundColor: Colors.transparent,
  //                       // Removes solid background
  //                       shadowColor: Colors.transparent,
  //                       // Removes shadow elevation
  //                       side: BorderSide(color: cs.error, width: 1.5),
  //                       // Adds outline
  //                       foregroundColor: cs.onError, // Text colour
  //                     ),
  //                     onPressed: _isSaving
  //                         ? null
  //                         : () => Navigator.of(context).pop(false),
  //                     child: Text('Cancel', style: TextStyle(color: cs.error)),
  //                   ),
  //                   ElevatedButton(
  //                     style: ElevatedButton.styleFrom(
  //                       backgroundColor: Colors.transparent,
  //                       // Removes solid background
  //                       shadowColor: Colors.transparent,
  //                       // Removes shadow elevation
  //                       side: BorderSide(color: cs.primary, width: 1.5),
  //                       // Adds outline
  //                       foregroundColor: cs.onPrimary, // Text colour
  //                     ),
  //                     onPressed: _isSaving
  //                         ? null
  //                         : () => _remove(cs: cs, sem: sem),
  //                     child: _isSaving
  //                         ? const SizedBox(
  //                             width: 16,
  //                             height: 16,
  //                             child: CircularProgressIndicator(strokeWidth: 2),
  //                           )
  //                         : Text('Remove',style: TextStyle(color: cs.primary)),
  //                   ),
  //                 ],
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }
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
                        'Remove Form',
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
                  widget.formListItem.name,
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
                        '"${widget.formListItem.name}" from this organization? '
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
                        minimumSize: const Size(110, 44),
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
