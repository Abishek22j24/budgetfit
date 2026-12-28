import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/food_cost_record.dart';
import '../services/calculation_storage_service.dart';
import '../services/database_service.dart';
import '../theme/app_spacing.dart';
import '../utils/date_formatter.dart';
import '../utils/responsive_padding.dart';
import '../widgets/confirmation_dialog.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/history_record_card.dart';
import '../widgets/section_heading.dart';
import 'calculation_result_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    super.key,
    this.refreshToken = 0,
    this.onStartCalculation,
    this.onDataChanged,
  });

  final int refreshToken;
  final VoidCallback? onStartCalculation;
  final VoidCallback? onDataChanged;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<FoodCostRecord> _records = const [];
  bool _isLoading = true;
  bool _isDeleting = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadRecords(showLoader: true);
  }

  @override
  void didUpdateWidget(covariant HistoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.refreshToken != oldWidget.refreshToken) {
      _loadRecords(showLoader: false);
    }
  }

  Future<void> _loadRecords({bool showLoader = false}) async {
    if (showLoader && !_isLoading && mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      final records = await DatabaseService.instance.getAllRecords();
      if (!mounted) {
        return;
      }
      setState(() {
        _records = records;
        _isLoading = false;
        _errorMessage = null;
      });
    } on DatabaseStorageException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _errorMessage = error.message;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _errorMessage =
            'Unable to load saved calculations right now. Please try again.';
      });
    }
  }

  void _openRecord(FoodCostRecord record) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CalculationResultScreen(
          result: record.toResult(),
          isAlreadySaved: true,
        ),
      ),
    );
  }

  Future<void> _confirmDeleteRecord(FoodCostRecord record) async {
    if (_isDeleting || record.id == null) {
      return;
    }

    final formattedDate =
        DateFormatter.formatShortDateTime(record.calculatedAt);
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: 'Delete Calculation?',
      message:
          'Remove the calculation saved on $formattedDate? This action cannot '
          'be undone.',
      confirmLabel: 'Delete',
      cancelLabel: 'Cancel',
      isDestructive: true,
      icon: Icons.delete_outline,
    );

    if (!confirmed || !mounted) {
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    setState(() {
      _isDeleting = true;
    });

    try {
      final deletedCount =
          await DatabaseService.instance.deleteRecordById(record.id!);
      if (!mounted) {
        return;
      }

      if (deletedCount > 0) {
        setState(() {
          _records = _records.where((item) => item.id != record.id).toList();
          _isDeleting = false;
        });
        widget.onDataChanged?.call();
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('Calculation record deleted.'),
            ),
          );
      } else {
        setState(() {
          _isDeleting = false;
        });
        await _loadRecords(showLoader: false);
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('This record was already removed.'),
            ),
          );
      }
    } on DatabaseStorageException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isDeleting = false;
      });
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: colorScheme.error,
            content: Text(
              error.message,
              style: TextStyle(color: colorScheme.onError),
            ),
          ),
        );
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isDeleting = false;
      });
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: colorScheme.error,
            content: Text(
              'Unable to delete this calculation right now. Please try again.',
              style: TextStyle(color: colorScheme.onError),
            ),
          ),
        );
    }
  }

  Future<void> _confirmClearAll() async {
    if (_isDeleting || _records.isEmpty) {
      return;
    }

    final count = _records.length;
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: 'Clear All History?',
      message:
          'Delete all $count saved ${count == 1 ? 'calculation' : 'calculations'} '
          'from local storage? This action cannot be undone.',
      confirmLabel: 'Clear All',
      cancelLabel: 'Cancel',
      isDestructive: true,
      icon: Icons.delete_sweep_outlined,
    );

    if (!confirmed || !mounted) {
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    setState(() {
      _isDeleting = true;
    });

    try {
      await DatabaseService.instance.deleteAllRecords();
      if (!mounted) {
        return;
      }

      setState(() {
        _records = const [];
        _isDeleting = false;
      });
      widget.onDataChanged?.call();

      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('All calculation history has been cleared.'),
          ),
        );
    } on DatabaseStorageException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isDeleting = false;
      });
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: colorScheme.error,
            content: Text(
              error.message,
              style: TextStyle(color: colorScheme.onError),
            ),
          ),
        );
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isDeleting = false;
      });
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: colorScheme.error,
            content: Text(
              'Unable to clear calculation history right now. Please try again.',
              style: TextStyle(color: colorScheme.onError),
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return EmptyStateView(
        icon: Icons.error_outline,
        title: 'Could Not Load History',
        description: _errorMessage!,
        actionLabel: 'Retry',
        actionIcon: Icons.refresh_outlined,
        onAction: () => _loadRecords(showLoader: true),
      );
    }

    if (_records.isEmpty) {
      return EmptyStateView(
        icon: Icons.history_outlined,
        title: 'No Saved Calculations',
        description:
            'Calculate your household food cost ratio and save the result to '
            'track your history here.',
        actionLabel:
            widget.onStartCalculation != null ? 'Calculate Now' : null,
        actionIcon: Icons.calculate_outlined,
        onAction: widget.onStartCalculation,
      );
    }

    return RefreshIndicator(
      onRefresh: () => _loadRecords(showLoader: false),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: ResponsivePadding.screen(context),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
            maxWidth: AppConstants.maxWideContentWidth,
          ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeading(
                  title: 'Saved Calculations',
                  subtitle:
                      '${_records.length} ${_records.length == 1 ? 'record' : 'records'} · Newest first',
                  trailing: TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.error,
                    ),
                    onPressed: _isDeleting ? null : _confirmClearAll,
                    icon: const Icon(
                      Icons.delete_sweep_outlined,
                      size: AppSpacing.iconSm,
                    ),
                    label: const Text('Clear All'),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                for (var i = 0; i < _records.length; i++) ...[
                  HistoryRecordCard(
                    record: _records[i],
                    onTap: () => _openRecord(_records[i]),
                    onDelete: _isDeleting
                        ? null
                        : () => _confirmDeleteRecord(_records[i]),
                  ),
                  if (i < _records.length - 1)
                    const SizedBox(height: AppSpacing.sm + 4),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
