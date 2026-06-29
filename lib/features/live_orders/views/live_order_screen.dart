import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:softdef_test/core/theme/app_strings.dart';
import 'package:softdef_test/core/theme/app_text_style.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/app_header.dart';
import '../../../shared/widgets/bottom_nav_bar.dart';
import '../../../shared/widgets/order_card.dart';
import '../controllers/live_orders_controller.dart';

class LiveOrdersScreen extends GetView<LiveOrdersController> {
  const LiveOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      initialIndex: 1,
      child: Scaffold(
        appBar: AppHeader(title: AppStrings.appTitle, dateLabel: '22-02-2023'),
        body: Column(
          children: [
            // Top outer tabs (Schedule / Live Orders / Shelf Life / Preprepared)
            _OuterTabBar(),

            // Inner tab bar (Running Orders / Ala Carte Menu)
            _InnerTabBar(controller: controller),

            // Order list
            Expanded(
              child: Obx(() {
                final orders = controller.orders;
                if (orders.isEmpty) {
                  return const Center(
                    child: Text('No orders', style: AppTextStyles.bodyRegular),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 16),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    final order = orders[index];
                    return OrderCard(
                      order: order,
                      onTap: () => controller.toggleExpand(index),
                      onCancel: () => controller.cancelOrder(index),
                      onAssign: (itemIndex) =>
                          controller.assignItem(index, itemIndex),
                    );
                  },
                );
              }),
            ),
          ],
        ),
        bottomNavigationBar: Obx(
          () => AppBottomNavBar(
            currentIndex: controller.selectedBottomNavIndex.value,
            onTap: controller.selectBottomNav,
          ),
        ),
      ),
    );
  }
}

class _OuterTabBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.bgPrimary,
      child: TabBar(
        controller: DefaultTabController.of(context),
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: AppTextStyles.tabSelected,
        unselectedLabelStyle: AppTextStyles.tabUnselected,
        labelColor: AppColors.tabSelected,
        unselectedLabelColor: AppColors.tabUnselected,
        indicatorColor: AppColors.tabIndicator,
        indicatorWeight: 2,
        dividerColor: AppColors.border,
        labelPadding: const EdgeInsets.symmetric(horizontal: 16),
        tabs: const [
          Tab(text: AppStrings.tabSchedule, height: 40),
          Tab(text: AppStrings.tabLiveOrders, height: 40),
          Tab(text: AppStrings.tabShelfLife, height: 40),
          Tab(text: AppStrings.tabPreprepared, height: 40),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              Get.offNamed('/schedule');
              break;
            case 2:
              Get.offNamed('/shelf-life');
              break;
          }
        },
      ),
    );
  }
}

class _InnerTabBar extends StatelessWidget {
  final LiveOrdersController controller;

  const _InnerTabBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selected = controller.selectedTab.value;
      return Container(
        decoration: const BoxDecoration(
          color: AppColors.bgPrimary,
          border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
        ),
        child: Row(
          children: [
            _InnerTab(
              label: AppStrings.runningOrders,
              isSelected: selected == 0,
              onTap: () => controller.switchTab(0),
            ),
            _InnerTab(
              label: AppStrings.alaCarteMenu,
              isSelected: selected == 1,
              onTap: () => controller.switchTab(1),
            ),
          ],
        ),
      );
    });
  }
}

class _InnerTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _InnerTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? AppColors.tabIndicator : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          label,
          style: isSelected
              ? AppTextStyles.tabSelected
              : AppTextStyles.tabUnselected,
        ),
      ),
    );
  }
}
