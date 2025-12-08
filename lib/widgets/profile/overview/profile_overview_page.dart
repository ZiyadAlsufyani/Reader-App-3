import 'package:flutter/material.dart';
import 'package:reader_app/widgets/profile/overview/profile_info_card.dart';
import 'package:reader_app/widgets/profile/overview/goal_progress_card.dart';

import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:reader_app/services/statistics_service.dart';

class ProfileOverviewPage extends StatefulWidget {
  const ProfileOverviewPage({super.key});

  @override
  State<ProfileOverviewPage> createState() => _ProfileOverviewPageState();
}

class _ProfileOverviewPageState extends State<ProfileOverviewPage> {
  bool _isLoading = true;
  bool _isEditing = false;

  // Goals
  int _readingGoal = 5;

  // Actual Stats
  int _minutesRead = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      // Fetch Daily Reading Time
      final dailySeconds = await StatisticsService.getDailyReadingTime();

      // Fetch Goals
      final readingGoal = await StatisticsService.getReadingGoal();

      if (mounted) {
        setState(() {
          _minutesRead = (dailySeconds / 60).round();
          _readingGoal = readingGoal;
          _isLoading = false;
        });
      }
    } catch (e) {
      safePrint('Error loading profile overview data: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _updateReadingGoal(int newGoal) async {
    await StatisticsService.saveReadingGoal(newGoal);
    setState(() => _readingGoal = newGoal);
  }

  void _showReadingGoalDialog() {
    showDialog(
      context: context,
      builder: (context) => _GoalSelectionDialog(
        title: 'حدد هدف القراءة اليومي',
        initialValue: _readingGoal,
        min: 3,
        max: 15,
        unit: 'دقيقة',
        onSelected: (val) {
          _updateReadingGoal(val);
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ProfileInfoCard(),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'أهداف القراءة',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              IconButton(
                icon: Icon(_isEditing ? Icons.check : Icons.edit, size: 20),
                onPressed: () {
                  setState(() {
                    _isEditing = !_isEditing;
                  });
                },
                tooltip: _isEditing ? 'حفظ' : 'تعديل الأهداف',
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _buildEditableCard(
          child: GoalProgressCard(
            title: 'القراءة اليومية',
            subtitle: 'دقيقة $_minutesRead/$_readingGoal',
            progress: (_readingGoal > 0)
                ? (_minutesRead / _readingGoal).clamp(0.0, 1.0)
                : 0,
            icon: Icons.access_time,
          ),
          onTap: _showReadingGoalDialog,
        ),
      ],
    );
  }

  Widget _buildEditableCard(
      {required Widget child, required VoidCallback onTap}) {
    if (!_isEditing) return child;

    return Stack(
      children: [
        child,
        Positioned.fill(
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: Theme.of(context).primaryColor, width: 2),
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                ),
                child: Center(
                  child:
                      Icon(Icons.edit, color: Theme.of(context).primaryColor),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GoalSelectionDialog extends StatefulWidget {
  final String title;
  final int initialValue;
  final int min;
  final int max;
  final String unit;
  final Function(int) onSelected;

  const _GoalSelectionDialog({
    required this.title,
    required this.initialValue,
    required this.min,
    required this.max,
    required this.unit,
    required this.onSelected,
  });

  @override
  State<_GoalSelectionDialog> createState() => _GoalSelectionDialogState();
}

class _GoalSelectionDialogState extends State<_GoalSelectionDialog> {
  late int _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$_currentValue ${widget.unit}',
              style: Theme.of(context).textTheme.headlineSmall),
          Slider(
            value: _currentValue.toDouble(),
            min: widget.min.toDouble(),
            max: widget.max.toDouble(),
            divisions: (widget.max - widget.min),
            label: _currentValue.toString(),
            onChanged: (val) {
              setState(() => _currentValue = val.round());
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: () => widget.onSelected(_currentValue),
          child: const Text('حفظ'),
        ),
      ],
    );
  }
}
