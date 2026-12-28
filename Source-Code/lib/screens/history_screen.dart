import 'package:flutter/material.dart';

import '../models/food_cost_record.dart';
import '../services/calculation_storage_service.dart';
import '../services/database_service.dart';
import '../theme/app_spacing.dart';
import '../utils/responsive_padding.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/history_record_card.dart';
import '../widgets/section_heading.dart';
import 'calculation_result_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    super.key,
    this.refreshToken = 0,
    this.onStartCalculation,
  });

  final int refreshToken;
  final VoidCallback? onStartCalculation;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  static const double _maxContentWidth = 880;

  List<FoodCostRecord> _records = const [];
  bool _isLoading = true;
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

  @override
  Widget build(BuildContext context) {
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
      onRefresh: _loadRecords,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: ResponsivePadding.screen(context),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeading(
                  title: 'Saved Calculations',
                  subtitle:
                      '${_records.length} ${_records.length == 1 ? 'record' : 'records'} · Newest first',
                ),
                const SizedBox(height: AppSpacing.sm),
                for (var i = 0; i < _records.length; i++) ...[
                  HistoryRecordCard(
                    record: _records[i],
                    onTap: () => _openRecord(_records[i]),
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
