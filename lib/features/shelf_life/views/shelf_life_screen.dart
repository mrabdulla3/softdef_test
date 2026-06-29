import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:softdef_test/core/theme/app_strings.dart';
import 'package:softdef_test/core/theme/app_text_style.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/app_header.dart';
import '../../../shared/widgets/bottom_nav_bar.dart';
import '../../../shared/widgets/shelf_item_row.dart';
import '../controllers/shelf_life_controller.dart';

class ShelfLifeScreen extends GetView<ShelfLifeController> {
  const ShelfLifeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      initialIndex: 2,
      child: Scaffold(
        appBar: AppHeader(title: AppStrings.appTitle, dateLabel: '22-02-2023'),
        body: Obx(() {
          final items = controller.filteredItems;

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _OuterTabBar()),
              const SliverToBoxAdapter(child: ShelfTableHeader()),
              if (items.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Text('No items', style: AppTextStyles.bodyRegular),
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) =>
                        ShelfItemRow(item: items[index], isEven: index.isEven),
                    childCount: items.length,
                  ),
                ),
            ],
          );
        }),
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
            case 1:
              Get.offNamed('/live-orders');
              break;
          }
        },
      ),
    );
  }
}
