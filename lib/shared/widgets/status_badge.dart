import 'package:flutter/material.dart';
import 'package:softdef_test/core/theme/app_text_style.dart';
import '../../core/theme/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  Color _bgColor() {
    switch (status.toLowerCase()) {
      case 'preparing':
        return AppColors.statusPreparing;
      case 'prepared':
        return AppColors.statusPrepared;
      case 'assign':
        return AppColors.statusAssign;
      default:
        return AppColors.textMuted;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAssign = status.toLowerCase() == 'assign';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isAssign ? Colors.transparent : _bgColor(),
        borderRadius: BorderRadius.circular(5),
        border: isAssign
            ? Border.all(color: AppColors.statusAssign, width: 1)
            : null,
      ),
      child: Text(
        status,
        style: AppTextStyles.statusBadge.copyWith(
          color: isAssign ? AppColors.statusAssign : Colors.white,
        ),
      ),
    );
  }
}
