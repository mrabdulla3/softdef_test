import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:softdef_test/core/theme/app_strings.dart';
import '../../../core/routes/app_routes.dart';
import '../../../shared/widgets/app_header.dart';
import '../../../shared/widgets/app_tab_bar.dart';
import '../../../shared/widgets/bottom_nav_bar.dart';
import '../../../shared/widgets/shift_card.dart';
import '../../../shared/widgets/time_slot_row.dart';
import '../controllers/schedule_controller.dart';

class ScheduleScreen extends GetView<ScheduleController> {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppHeader(
          title: AppStrings.appTitle,
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined, size: 22),
              onPressed: () {},
            ),
          ],
        ),
        body: Column(
          children: [
            // Top tab bar
            Builder(
              builder: (context) {
                return AppTabBar(
                  tabs: const [
                    AppStrings.tabSchedule,
                    AppStrings.tabLiveOrders,
                    AppStrings.tabShelfLife,
                    AppStrings.tabPreprepared,
                  ],
                  controller: DefaultTabController.of(context),
                );
              },
            ),

            // Time slot picker
            Obx(
              () => TimeSlotRow(
                slots: controller.timeSlots,
                selectedIndex: controller.selectedTimeSlotIndex.value,
                onSlotTap: controller.selectTimeSlot,
              ),
            ),

            // Main content
            Expanded(
              child: TabBarView(
                children: [
                  _ScheduleTabContent(controller: controller),
                  // Navigate to Live Orders on tab tap
                  _RedirectTab(route: AppRoutes.liveOrders),
                  _RedirectTab(route: AppRoutes.shelfLife),
                  const _EmptyTab(label: 'Preprepared coming soon'),
                ],
              ),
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

class _ScheduleTabContent extends StatelessWidget {
  final ScheduleController controller;

  const _ScheduleTabContent({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final guestShifts = controller.guestBuffetShifts;
      final eventShifts = controller.eventDateShifts;

      return ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          // Guest Buffet section
          if (guestShifts.isNotEmpty) ...[
            _SectionHeader(label: 'Guest Buffet'),
            ...guestShifts.map((s) => ShiftCard(shift: s, isGuestBuffet: true)),
          ],

          // Event Dates section
          if (eventShifts.isNotEmpty) ...[
            _SectionHeader(label: 'Event Dates'),
            ...eventShifts.map(
              (s) => ShiftCard(shift: s, isGuestBuffet: false),
            ),
          ],
        ],
      );
    });
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;

  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFF9E9E9E),
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _RedirectTab extends StatelessWidget {
  final String route;

  const _RedirectTab({required this.route});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.offNamed(route);
    });
    return const SizedBox.shrink();
  }
}

class _EmptyTab extends StatelessWidget {
  final String label;

  const _EmptyTab({required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        label,
        style: const TextStyle(fontSize: 14, color: Color(0xFF9E9E9E)),
      ),
    );
  }
}
