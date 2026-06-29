import 'package:flutter/material.dart';
import 'package:softdef_test/core/theme/app_text_style.dart';
import '../../core/theme/app_colors.dart';

class AppTabBar extends StatelessWidget {
  final List<String> tabs;
  final TabController controller;

  const AppTabBar({super.key, required this.tabs, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.bgPrimary,
      child: TabBar(
        controller: controller,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: AppTextStyles.tabSelected,
        unselectedLabelStyle: AppTextStyles.tabUnselected,
        labelColor: AppColors.tabSelected,
        unselectedLabelColor: AppColors.tabUnselected,
        indicatorColor: AppColors.tabIndicator,
        indicatorWeight: 2,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: AppColors.border,
        padding: EdgeInsets.zero,
        labelPadding: const EdgeInsets.symmetric(horizontal: 16),
        tabs: tabs.map((t) => Tab(text: t, height: 40)).toList(),
      ),
    );
  }
}
