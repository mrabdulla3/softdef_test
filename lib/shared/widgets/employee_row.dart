import 'package:flutter/material.dart';
import 'package:softdef_test/core/theme/app_text_style.dart';
import '../../core/theme/app_colors.dart';

class EmployeeRow extends StatelessWidget {
  final String duration;
  final String name;
  final String role;

  const EmployeeRow({
    super.key,
    required this.duration,
    required this.name,
    required this.role,
  });

  Color _roleColor(String role) {
    switch (role) {
      case 'Head Chef':
        return AppColors.chipHeadChef;
      case 'Sous Chef':
        return AppColors.chipSousChef;
      case 'Line Chef':
        return AppColors.chipLineChef;
      default:
        return AppColors.accent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.accentLight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // Duration badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(duration, style: AppTextStyles.durationBadge),
          ),
          const SizedBox(width: 10),

          // Name
          Expanded(
            child: Text(
              name,
              style: AppTextStyles.employeeName,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // Role chip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: _roleColor(role),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              role,
              style: AppTextStyles.caption.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
