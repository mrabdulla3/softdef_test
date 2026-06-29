import 'package:flutter/material.dart';
import 'package:softdef_test/core/theme/app_text_style.dart';
import 'package:softdef_test/data/models/shift_item_model.dart';
import '../../core/theme/app_colors.dart';

class ShelfItemRow extends StatelessWidget {
  final ShelfItemModel item;
  final bool isEven;

  const ShelfItemRow({super.key, required this.item, this.isEven = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isEven ? AppColors.bgSecondary : AppColors.bgPrimary,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(item.itemId, style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 3,
            child: Text(item.itemName, style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 3,
            child: Text(item.itemType, style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 3,
            child: Text(
              item.preservation,
              style: AppTextStyles.tableCell,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class ShelfTableHeader extends StatelessWidget {
  const ShelfTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        color: AppColors.bgPrimary,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Row(
        children: const [
          Expanded(
            flex: 2,
            child: Text('Item ID', style: AppTextStyles.tableHeader),
          ),
          Expanded(
            flex: 3,
            child: Text('Item Name', style: AppTextStyles.tableHeader),
          ),
          Expanded(
            flex: 3,
            child: Text('Item Type', style: AppTextStyles.tableHeader),
          ),
          Expanded(
            flex: 3,
            child: Text('Preservation', style: AppTextStyles.tableHeader),
          ),
        ],
      ),
    );
  }
}
