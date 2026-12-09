
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:venue_flow_app/features/venues/data/venues_controller.dart';
import 'package:venue_flow_app/features/venues/domain/venue_response.dart';

import '../../../../core/theme/theme_x.dart';

/// Dialog for confirming the removal of a venue from an organization.
class DeleteVenueDialog extends ConsumerStatefulWidget {
  const DeleteVenueDialog({
    super.key,
    required this.venue,
  });

  final VenueResponse venue;

  /// Displays the delete confirmation dialog.
  ///
  /// Returns true when the venue is successfully removed,
  /// or false/null when the dialog is dismissed.
  static Future<bool?> show(
      BuildContext context,
      VenueResponse venue,
      ) {
    return showDialog<bool>(
      context: context,
      builder: (_) => DeleteVenueDialog(venue: venue),
    );
  }

  @override
  ConsumerState<DeleteVenueDialog> createState() =>
      _DeleteVenueDialogState();
}

class _DeleteVenueDialogState extends ConsumerState<DeleteVenueDialog> {
  // ---------------------------------------------------------------------------
  // State
  // ---------------------------------------------------------------------------

  bool _isSaving = false;

  // ---------------------------------------------------------------------------
  // Remove venue
  // ---------------------------------------------------------------------------

  /// Removes the selected venue from the organization.
  Future<void> _remove({
    required ColorScheme cs,
    required dynamic sem,
  }) async {
    if (_isSaving) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final repo = ref.read(venuesControllerProvider.notifier);

      await repo.removeVenue(
        venueId: widget.venue.id,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: sem.success,
          content: const Text('Venue removed successfully'),
        ),
      );

      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: cs.error,
          content: Text('Unable to remove venue: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  // ---------------------------------------------------------------------------
  // Dialog layout
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final sem = context.semantic;
    final textTheme = theme.textTheme;

    // Keep the confirmation dialog compact on desktop
    // while allowing it to fit smaller screens.
    final dialogWidth =
    (screenSize.width - 32).clamp(0.0, 520.0).toDouble();

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 24,
      ),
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
                        'Remove Venue',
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
                  widget.venue.name,
                  style: textTheme.bodyMedium?.copyWith(
                    color: sem.textMuted,
                  ),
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
                            '"${widget.venue.name}" from this organization? '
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

                Divider(
                  height: 1,
                  color: sem.borderSubtle,
                ),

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
