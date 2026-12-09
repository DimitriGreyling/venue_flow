import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:venue_flow_app/core/theme/app_theme.dart';
import 'package:venue_flow_app/features/customers/domain/register_customer.dart';
import 'package:venue_flow_app/features/customers/presentation/customer_controller.dart';
import '../../../../core/theme/theme_x.dart' show ThemeX;
import '../../../../core/widgets/customer_auto_complete.dart';
import '../../domain/customer.dart';
import '../../domain/link_customer_to_org.dart';

///
/// Dialog popup to add a customer to a organization
///
class AddCustomerDialog extends ConsumerStatefulWidget {
  const AddCustomerDialog({super.key});

  static Future<bool?> show(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (_) => const AddCustomerDialog(),
    );
  }

  @override
  ConsumerState<AddCustomerDialog> createState() => _AddCustomerDialogState();
}

class _AddCustomerDialogState extends ConsumerState<AddCustomerDialog>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _surnameController = TextEditingController();
  final _emailController = TextEditingController();

  bool _isNewCustomer = false;
  bool _hasSelectedCustomer = false;
  bool _isSaving = false;

  Customer? _selectedCustomer;

  @override
  void dispose() {
    _firstNameController.dispose();
    _surnameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _toggleNewCustomer(bool? value) {
    if (value == null || value == _isNewCustomer) return;

    setState(() {
      _isNewCustomer = value;
    });
  }

  Future<void> _save({
    required ColorScheme cs,
    required AppSemanticColors sem,
  }) async {
    try {
      if (_isSaving) return;

      setState(() {
        _isSaving = true;
      });

      if (!_formKey.currentState!.validate()) {
        setState(() {
          _isSaving = false;
        });
        return;
      }

      final repo = ref.watch(customerControllerProvider.notifier);

      if (_isNewCustomer) {
        await repo.registerCustomer(
          /// Password will be over written by the system and sent to the user via email
          RegisterCustomer(
            firstName: _firstNameController.text,
            lastName: _surnameController.text,
            email: _emailController.text,
          ),
        );
      } else {
        await repo.linkCustomer(
          LinkCustomerToOrg(userId: _selectedCustomer!.userId, roleId: ''),
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: sem.success,
          content: Text('Customer added successfully'),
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
                        'Add Customer',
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
                  'Select an existing customer or register a new customer.',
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
                          CustomerAutoComplete(
                            isDisabled: _isSaving || _isNewCustomer,
                            onCustomerSelected: (customer) {
                              _selectedCustomer = customer;

                              setState(() {
                                _isNewCustomer = false;
                                _hasSelectedCustomer =
                                    customer != null;
                              });
                            },
                          ),

                          const SizedBox(height: 8),

                          CheckboxListTile(
                            enabled: !_isSaving && !_hasSelectedCustomer,
                            contentPadding: EdgeInsets.zero,
                            value: _isNewCustomer,
                            onChanged: !_isSaving && !_hasSelectedCustomer
                                ? _toggleNewCustomer
                                : null,
                            title: const Text('Register new customer'),
                            controlAffinity:
                            ListTileControlAffinity.leading,
                          ),

                          const SizedBox(height: 8),

                          // Dynamically display the appropriate customer form.
                          AnimatedSize(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                            alignment: Alignment.topCenter,
                            child: _isNewCustomer
                                ? addNewCustomer()
                                : _hasSelectedCustomer
                                ? selectedCustomerDetailsView(
                              customer: _selectedCustomer,
                            )
                                : const SizedBox.shrink(),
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
                        minimumSize: const Size(100, 44),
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
                          : const Text('Add Customer'),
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

  Widget addNewCustomer() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 16),
        TextFormField(
          enabled: !_isSaving,
          controller: _firstNameController,
          decoration: const InputDecoration(
            labelText: 'First Name',
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (_isNewCustomer && (value == null || value.trim().isEmpty)) {
              return 'Enter a first name';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          enabled: !_isSaving,
          controller: _surnameController,
          decoration: const InputDecoration(
            labelText: 'Surname',
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (_isNewCustomer && (value == null || value.trim().isEmpty)) {
              return 'Enter a surname';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          enabled: !_isSaving,
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email',
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (!_isNewCustomer) return null;

            final email = value?.trim() ?? '';
            if (email.isEmpty) {
              return 'Enter an email address';
            }

            if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
              return 'Enter a valid email address';
            }

            return null;
          },
        ),
      ],
    );
  }

  Widget selectedCustomerDetailsView({Customer? customer}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Selected Customer:'),
        const SizedBox(height: 16),
        TextFormField(
          enabled: false,
          controller: TextEditingController(text: customer?.fullName ?? ''),
          decoration: const InputDecoration(
            labelText: 'Full Name',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          enabled: false,
          controller: TextEditingController(text: customer?.email ?? ''),
          decoration: const InputDecoration(
            labelText: 'Email',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
