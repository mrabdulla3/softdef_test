import 'package:flutter/material.dart';
import 'package:softdef_test/core/theme/app_text_style.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/shift_model.dart';
import 'employee_row.dart';

class ShiftCard extends StatelessWidget {
  final ShiftModel shift;
  final bool isGuestBuffet;

  const ShiftCard({super.key, required this.shift, this.isGuestBuffet = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Meal name header
          Text(shift.mealName, style: AppTextStyles.shiftType),
          const SizedBox(height: 10),

          if (isGuestBuffet) ...[
            // Prep time + Serve time row
            Row(
              children: [
                Expanded(
                  child: _TimeInfo(
                    label: 'Preparation Time',
                    value: '${shift.prepTimeStart} - ${shift.prepTimeEnd}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _TimeInfo(
                    label: 'Serve Time',
                    value: '${shift.serveTimeStart} - ${shift.serveTimeEnd}',
                    linkText: shift.serveLocation,
                  ),
                ),
              ],
            ),
          ] else ...[
            // Event info row
            Row(
              children: [
                Expanded(
                  child: _InfoItem(
                    label: 'Event Name',
                    value: shift.eventName ?? 'N/A',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _TimeInfo(
                    label: 'Preparation Time',
                    value: '${shift.prepTimeStart} - ${shift.serveTimeEnd}',
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.divider),
          const SizedBox(height: 10),

          // Employee rows
          ...shift.employees.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: EmployeeRow(
                duration: e.duration,
                name: e.name,
                role: e.role,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeInfo extends StatelessWidget {
  final String label;
  final String value;
  final String? linkText;

  const _TimeInfo({required this.label, required this.value, this.linkText});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.shiftLabel),
        const SizedBox(height: 2),
        Text(value, style: AppTextStyles.shiftValue),
        if (linkText != null) ...[
          const SizedBox(height: 2),
          Text(linkText!, style: AppTextStyles.link),
        ],
      ],
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;

  const _InfoItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.shiftLabel),
        const SizedBox(height: 2),
        Text(value, style: AppTextStyles.shiftValue),
      ],
    );
  }
}
