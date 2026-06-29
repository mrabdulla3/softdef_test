import 'package:flutter/material.dart';
import 'package:softdef_test/core/theme/app_text_style.dart';
import '../../core/theme/app_colors.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? dateLabel;
  final List<Widget>? actions;

  const AppHeader({
    super.key,
    required this.title,
    this.dateLabel,
    this.actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.bgPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      title: Text(title, style: AppTextStyles.screenTitle),
      actions: [
        if (dateLabel != null)
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 14,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 5),
                Text(dateLabel!, style: AppTextStyles.dateBadge),
              ],
            ),
          ),
        if (actions != null) ...actions!,
      ],
    );
  }
}
