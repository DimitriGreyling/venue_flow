import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:venue_flow_app/core/enums/venue_type.dart';
import 'package:venue_flow_app/core/theme/app_theme.dart';
import 'package:venue_flow_app/features/venues/domain/create_venue_request.dart';
import 'package:venue_flow_app/features/venues/domain/update_venue_request.dart';
import 'package:venue_flow_app/features/venues/domain/venue_response.dart';
import '../../../../core/theme/theme_x.dart';
import '../../data/venue_repository.dart';

///
/// Dialog popup to edit a venue
///
class AddVenueDialog extends ConsumerStatefulWidget {
  const AddVenueDialog({super.key});

  static Future<bool?> show(BuildContext context) {
    return showDialog<bool>(context: context, builder: (_) => AddVenueDialog());
  }

  @override
  ConsumerState<AddVenueDialog> createState() => _EditVenueDialogState();
}

class _EditVenueDialogState extends ConsumerState<AddVenueDialog>
    with TickerProviderStateMixin {
  // One form key per tab.
  final _generalFormKey = GlobalKey<FormState>();
  final _contactFormKey = GlobalKey<FormState>();
  final _addressFormKey = GlobalKey<FormState>();
  final _capacityFormKey = GlobalKey<FormState>();

  late final TabController _tabController;

  // General
  final _venueNameController = TextEditingController();
  final _venueDescriptionController = TextEditingController();
  final _venueTypeController = TextEditingController();

  // Address
  final _addressLine1Controller = TextEditingController();
  final _addressLine2Controller = TextEditingController();
  final _suburbController = TextEditingController();
  final _cityController = TextEditingController();
  final _provinceController = TextEditingController();
  final _postalCodeController = TextEditingController();
  final _countryController = TextEditingController();

  // Capacity
  final _minimumCapacityController = TextEditingController();
  final _maximumCapacityController = TextEditingController();

  // Contact
  final _contactNameController = TextEditingController();
  final _contactEmailController = TextEditingController();
  final _contactPhoneController = TextEditingController();

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _venueNameController.dispose();
    _venueDescriptionController.dispose();
    _venueTypeController.dispose();
    _addressLine1Controller.dispose();
    _addressLine2Controller.dispose();
    _suburbController.dispose();
    _cityController.dispose();
    _provinceController.dispose();
    _postalCodeController.dispose();
    _countryController.dispose();
    _minimumCapacityController.dispose();
    _maximumCapacityController.dispose();
    _contactNameController.dispose();
    _contactEmailController.dispose();
    _contactPhoneController.dispose();
    super.dispose();
  }

  /// Validates every tab, including tabs that the user has not opened.
  ///
  /// Returns true only if all four forms are valid.
  bool _validateAllTabs() {
    final formKeys = <GlobalKey<FormState>>[
      _generalFormKey,
      _contactFormKey,
      _addressFormKey,
      _capacityFormKey,
    ];

    int? firstInvalidTab;

    for (var i = 0; i < formKeys.length; i++) {
      final formState = formKeys[i].currentState;

      if (formState == null || !formState.validate()) {
        firstInvalidTab ??= i;
      }
    }

    if (firstInvalidTab != null) {
      _tabController.animateTo(firstInvalidTab);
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

  String? _phoneValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Contact phone is required';
    }

    // Remove spaces, hyphens and brackets.
    final phone = value.replaceAll(RegExp(r'[\s\-()]'), '');

    // South African mobile or landline format.
    final phoneRegex = RegExp(r'^(?:(?:\+27|0027)|0)(?:[1-8]\d{8})$');

    if (!phoneRegex.hasMatch(phone)) {
      return 'Enter a valid South African phone number';
    }

    return null;
  }

  String? _emailValidator(String? value) {
    // Contact email is optional, but must be valid when provided.
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final email = value.trim();
    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    if (!emailPattern.hasMatch(email)) {
      return 'Enter a valid email address';
    }

    return null;
  }

  String? _capacityValidator(String? value, String fieldName) {
    // Capacity is optional.
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    final capacity = int.tryParse(value.trim());

    if (capacity == null) {
      return '$fieldName must be a whole number';
    }

    if (capacity < 0) {
      return '$fieldName cannot be negative';
    }

    return null;
  }

  String? _maximumCapacityValidator(String? value) {
    final basicError = _capacityValidator(value, 'Maximum capacity');

    if (basicError != null) {
      return basicError;
    }

    final minimumText = _minimumCapacityController.text.trim();
    final maximumText = value?.trim() ?? '';

    if (minimumText.isEmpty || maximumText.isEmpty) {
      return null;
    }

    final minimum = int.tryParse(minimumText);
    final maximum = int.tryParse(maximumText);

    if (minimum != null && maximum != null && maximum < minimum) {
      return 'Maximum must be at least the minimum';
    }

    return null;
  }

  Future<void> _save({
    required ColorScheme cs,
    required AppSemanticColors sem,
  }) async {
    try {
      if (_isSaving) return;

      // Validate before starting the save operation.
      if (!_validateAllTabs()) {
        return;
      }

      setState(() {
        _isSaving = true;
      });

      final repo = ref.watch(venueRepositoryProvider);

      await repo.addVenue(
        request: CreateVenueRequest(
          name: _venueNameController.text,
          description: _venueDescriptionController.text,
          venueType: _venueTypeController.text,
          addressLine1: _addressLine1Controller.text,
          addressLine2: _addressLine2Controller.text,
          suburb: _suburbController.text,
          city: _cityController.text,
          province: _provinceController.text,
          postalCode: _postalCodeController.text,
          country: _countryController.text,
          minimumCapacity: int.tryParse(_minimumCapacityController.text) ?? 0,
          maximumCapacity: int.tryParse(_maximumCapacityController.text) ?? 0,
          contactName: _contactNameController.text,
          contactEmail: _contactEmailController.text,
          contactPhone: _contactPhoneController.text,
        ),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: sem.success,
          content: Text('Venue created successfully'),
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

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 960,
          maxHeight: screenSize.height * 0.85,
        ),
        child: SizedBox(
          width: screenSize.width * 0.9,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dialog header.
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Add Venue',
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
                  'Enter the details below to add a new venue to your organization.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: sem.textMuted,
                  ),
                ),

                const SizedBox(height: 16),

                // Form content.
                Flexible(
                  child: SingleChildScrollView(
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      alignment: Alignment.topCenter,
                      child: selectedVenueDetailsView(
                        cs: cs,
                        sem: sem,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                const Divider(height: 1),

                const SizedBox(height: 16),

                // Dialog actions.
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 120,
                      height: 44,
                      child: OutlinedButton(
                        onPressed: _isSaving
                            ? null
                            : () => Navigator.of(context).pop(false),
                        child: const Text('Cancel'),
                      ),
                    ),

                    const SizedBox(width: 12),

                    SizedBox(
                      width: 150,
                      height: 44,
                      child: FilledButton(
                        onPressed: _isSaving
                            ? null
                            : () => _save(cs: cs, sem: sem),
                        child: _isSaving
                            ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                            : const Text('Create Venue'),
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

  Widget selectedVenueDetailsView({
    required ColorScheme cs,
    required AppSemanticColors sem,
  }) {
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
                Tab(icon: Icon(Icons.store_outlined), text: 'General'),
                Tab(icon: Icon(Icons.contact_phone_outlined), text: 'Contact'),
                Tab(icon: Icon(Icons.location_on_outlined), text: 'Address'),
                Tab(icon: Icon(Icons.groups_outlined), text: 'Capacity'),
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
                  _buildGeneralTab(),
                  _buildContactTab(cs: cs, sem: sem),
                  _buildAddressTab(),
                  _buildCapacityTab(),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGeneralTab() {
    return Form(
      key: _generalFormKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [Text('Please enter the venue’s details below')],
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    enabled: !_isSaving,
                    controller: _venueNameController,
                    decoration: const InputDecoration(
                      labelText: 'Venue Name *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        _requiredValidator(value, 'Venue name'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<VenueType>(
                    decoration: const InputDecoration(
                      labelText: 'Venue Type *',
                      border: OutlineInputBorder(),
                    ),
                    items: VenueType.values
                        .map(
                          (type) => DropdownMenuItem<VenueType>(
                            value: type,
                            child: Text(type.toString()),
                          ),
                        )
                        .toList(),
                    initialValue: _venueTypeController.text.isNotEmpty
                        ? VenueType.values.cast<VenueType?>().firstWhere(
                            (type) =>
                                type.toString() == _venueTypeController.text,
                            orElse: () => null,
                          )
                        : null,
                    onChanged: _isSaving
                        ? null
                        : (venueType) {
                            _venueTypeController.text =
                                venueType?.toString() ?? '';
                          },
                    validator: (value) {
                      if (value == null) {
                        return 'Venue type is required';
                      }

                      return null;
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            TextFormField(
              enabled: !_isSaving,
              controller: _venueDescriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Venue Description',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactTab({
    required ColorScheme cs,
    required AppSemanticColors sem,
  }) {
    return Form(
      key: _contactFormKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [Text('Please enter the contact’s details below')],
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    enabled: !_isSaving,
                    controller: _contactNameController,
                    decoration: InputDecoration(
                      labelText: 'Contact Name  *',
                      hintText: 'Jane Doe',
                      hintStyle: TextStyle(
                        color: sem.textMuted,
                        fontStyle: FontStyle.italic,
                      ),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Contact name is required';
                      }

                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 16),

                Expanded(
                  child: TextFormField(
                    enabled: !_isSaving,
                    controller: _contactPhoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: 'Contact Phone *',
                      hintText: '082 123 4567',
                      border: OutlineInputBorder(),
                      hintStyle: TextStyle(
                        color: sem.textMuted,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    validator: _phoneValidator,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            TextFormField(
              enabled: !_isSaving,
              controller: _contactEmailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Contact Email *',
                hintText: 'acme@corp.com',
                hintStyle: TextStyle(
                  color: sem.textMuted,
                  fontStyle: FontStyle.italic,
                ),
                border: OutlineInputBorder(),
              ),
              validator: _emailValidator,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressTab() {
    return Form(
      key: _addressFormKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text('Please enter the venue’s address details below'),
                ],
              ),
            ),

            TextFormField(
              enabled: !_isSaving,
              controller: _addressLine1Controller,
              decoration: const InputDecoration(
                labelText: 'Address Line 1 *',
                border: OutlineInputBorder(),
              ),
              validator: (value) => _requiredValidator(value, 'Address line 1'),
            ),

            const SizedBox(height: 16),

            TextFormField(
              enabled: !_isSaving,
              controller: _addressLine2Controller,
              decoration: const InputDecoration(
                labelText: 'Address Line 2',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextFormField(
              enabled: !_isSaving,
              controller: _suburbController,
              decoration: const InputDecoration(
                labelText: 'Suburb *',
                border: OutlineInputBorder(),
              ),
              validator: (value) => _requiredValidator(value, 'Suburb'),
            ),

            const SizedBox(height: 16),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    enabled: !_isSaving,
                    controller: _cityController,
                    decoration: const InputDecoration(
                      labelText: 'City *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => _requiredValidator(value, 'City'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    enabled: !_isSaving,
                    controller: _provinceController,
                    decoration: const InputDecoration(
                      labelText: 'Province *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => _requiredValidator(value, 'Province'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    enabled: !_isSaving,
                    controller: _postalCodeController,
                    decoration: const InputDecoration(
                      labelText: 'Postal Code *',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    enabled: !_isSaving,
                    controller: _countryController,
                    decoration: const InputDecoration(
                      labelText: 'Country *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => _requiredValidator(value, 'Country'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCapacityTab() {
    return Form(
      key: _capacityFormKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text('Please enter the venue’s capacity details below'),
                ],
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    enabled: !_isSaving,
                    controller: _minimumCapacityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Minimum Capacity *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        _capacityValidator(value, 'Minimum capacity'),
                    onChanged: (_) {
                      // Revalidate maximum capacity when minimum changes.
                      _capacityFormKey.currentState?.validate();
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    enabled: !_isSaving,
                    controller: _maximumCapacityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Maximum Capacity *',
                      border: OutlineInputBorder(),
                    ),
                    validator: _maximumCapacityValidator,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
