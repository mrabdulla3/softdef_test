import 'package:flutter/material.dart';
import 'package:softdef_test/core/theme/app_text_style.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/order_model.dart';
import 'status_badge.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final VoidCallback? onTap;
  final VoidCallback? onCancel;
  final void Function(int itemIndex)? onAssign;

  const OrderCard({
    super.key,
    required this.order,
    this.onTap,
    this.onCancel,
    this.onAssign,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        children: [
          // Header row — always visible
          InkWell(
            onTap: onTap,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  _LabelValue(label: 'Order Id', value: order.orderId),
                  const SizedBox(width: 16),
                  _LabelValue(label: 'Room', value: order.room),
                  const SizedBox(width: 16),
                  _LabelValue(label: 'Order Status', value: order.status),
                  const Spacer(),
                  _LabelValue(label: 'Timer', value: order.timer),
                  const SizedBox(width: 8),
                  Icon(
                    order.isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.textMuted,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),

          // Expanded content
          if (order.isExpanded && order.items.isNotEmpty) ...[
            const Divider(height: 1, color: AppColors.divider),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Column(
                children: [
                  // Column headers
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: const [
                        Expanded(
                          flex: 3,
                          child: Text(
                            'Item Name',
                            style: AppTextStyles.tableHeader,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Quantity',
                            style: AppTextStyles.tableHeader,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Assigned',
                            style: AppTextStyles.tableHeader,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Status',
                            style: AppTextStyles.tableHeader,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Item rows
                  ...order.items.asMap().entries.map((entry) {
                    final i = entry.key;
                    final item = entry.value;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Text(
                              item.itemName,
                              style: AppTextStyles.tableCell,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              item.quantity,
                              style: AppTextStyles.tableCell,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: item.assignedTo != null
                                ? Text(
                                    item.assignedTo!,
                                    style: AppTextStyles.tableCell,
                                  )
                                : GestureDetector(
                                    onTap: () => onAssign?.call(i),
                                    child: const Text(
                                      'Assign',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.statusAssign,
                                      ),
                                    ),
                                  ),
                          ),
                          Expanded(
                            flex: 2,
                            child: StatusBadge(status: item.status),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 8),

                  // Cancel button
                  Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton(
                      onPressed: onCancel,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.textPrimary,
                        side: const BorderSide(color: AppColors.border),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        textStyle: AppTextStyles.buttonText,
                      ),
                      child: const Text('Cancel Order'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _LabelValue extends StatelessWidget {
  final String label;
  final String value;

  const _LabelValue({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.orderLabel),
        const SizedBox(height: 2),
        Text(value, style: AppTextStyles.orderValue),
      ],
    );
  }
}
