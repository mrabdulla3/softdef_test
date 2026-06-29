import 'package:flutter/material.dart';
import 'package:softdef_test/core/theme/app_text_style.dart';
import '../../core/theme/app_colors.dart';

class TimeSlotRow extends StatelessWidget {
  final List<String> slots;
  final int selectedIndex;
  final ValueChanged<int> onSlotTap;

  const TimeSlotRow({
    super.key,
    required this.slots,
    required this.selectedIndex,
    required this.onSlotTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        itemCount: slots.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () => onSlotTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.timeSlotActive
                    : AppColors.timeSlotInactive,
                borderRadius: BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: Text(
                slots[index],
                style: AppTextStyles.timeSlot.copyWith(
                  color: isSelected
                      ? AppColors.textWhite
                      : AppColors.textSecondary,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
