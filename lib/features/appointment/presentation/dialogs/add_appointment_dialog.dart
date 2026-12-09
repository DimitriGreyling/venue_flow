import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:venue_flow_app/core/theme/app_theme.dart';
import 'package:venue_flow_app/core/widgets/customer_multi_select_autocomplete.dart';
import 'package:venue_flow_app/core/widgets/date_picker_field.dart';
import 'package:venue_flow_app/features/customers/domain/register_customer.dart';
import 'package:venue_flow_app/features/customers/presentation/customer_controller.dart';
import '../../../../core/theme/theme_x.dart' show ThemeX;
import '../../../../core/widgets/customer_auto_complete.dart';
import '../../../customers/domain/customer.dart';

///
/// Dialog popup to add a customer to a organization
///
class AddAppointmentDialog extends ConsumerStatefulWidget {
  const AddAppointmentDialog({super.key});

  static Future<bool?> show({required BuildContext context}) {
    return showDialog<bool>(
      context: context,
      builder: (_) => const AddAppointmentDialog(),
    );
  }

  @override
  ConsumerState<AddAppointmentDialog> createState() =>
      _AddAppointmentDialogState();
}

class _AddAppointmentDialogState extends ConsumerState<AddAppointmentDialog>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  bool _isSaving = false;

  Customer? _selectedCustomer;
  DateTime? _selectedDate;

  final TextEditingController _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _save({
    required ColorScheme cs,
    required AppSemanticColors sem,
  }) async {
    try {
      // if (_isSaving) return;
      //
      // setState(() {
      //   _isSaving = true;
      // });
      //
      // if (!_formKey.currentState!.validate()) {
      //   setState(() {
      //     _isSaving = false;
      //   });
      //   return;
      // }
      //
      // final repo = ref.watch(customerControllerProvider.notifier);
      //
      // if (_isNewCustomer) {
      //   await repo.registerCustomer(
      //     /// Password will be over written by the system and sent to the user via email
      //     RegisterCustomer(
      //       firstName: _firstNameController.text,
      //       lastName: _surnameController.text,
      //       email: _emailController.text,
      //     ),
      //   );
      // } else {
      //   await repo.linkCustomer(
      //     LinkCustomerToOrg(userId: _selectedCustomer!.userId, roleId: ''),
      //   );
      // }
      //
      // if (!mounted) return;
      //
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     backgroundColor: sem.success,
      //     content: Text('Customer added successfully'),
      //   ),
      // );
      //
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

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000), // Earliest allowable date
      lastDate: DateTime(2100), // Latest allowable date
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final cs = Theme.of(context).colorScheme;
    final sem = context.semantic;
    final textTheme = Theme.of(context).textTheme;

    // Responsive width with a maximum for larger screens.
    final dialogWidth = (screenSize.width - 32).clamp(0.0, 560.0);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 24,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 560,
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
                // Header
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Add Appointment',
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
                  'Enter the appointment details and select the customers.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: sem.textMuted,
                  ),
                ),

                const SizedBox(height: 24),

                // Form content
                Flexible(
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormField(
                            controller: _titleController,
                            enabled: !_isSaving,
                            decoration: const InputDecoration(
                              labelText: 'Appointment Title',
                              border: OutlineInputBorder(),
                            ),
                          ),

                          const SizedBox(height: 16),

                          DatePickerField(
                            initialValue: DateTime.now(),
                            label: 'Appointment Date',
                            onDateChanged: (date) {
                              setState(() {
                                _selectedDate = date;
                              });
                            },
                          ),

                          const SizedBox(height: 16),

                          CustomerMultiSelectAutoComplete(
                            onCustomersChanged: (customers) {
                              print(
                                'Selected customers: '
                                    '${customers.map((c) => c.fullName).join(', ')}',
                              );

                              // Update your selected customers here when ready.
                              // setState(() {
                              //   _selectedCustomers = customers;
                              // });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Actions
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

                    FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(120, 44),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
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
                          : const Text('Create Appointment'),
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
