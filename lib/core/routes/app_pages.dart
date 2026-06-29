import 'package:get/get.dart';
import 'package:softdef_test/features/live_orders/bindings/live_order_binding.dart';
import 'package:softdef_test/features/live_orders/views/live_order_screen.dart';
import '../../features/schedule/bindings/schedule_binding.dart';
import '../../features/schedule/views/schedule_screen.dart';
import '../../features/shelf_life/bindings/shelf_life_binding.dart';
import '../../features/shelf_life/views/shelf_life_screen.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.schedule,
      page: () => const ScheduleScreen(),
      binding: ScheduleBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.liveOrders,
      page: () => const LiveOrdersScreen(),
      binding: LiveOrdersBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.shelfLife,
      page: () => const ShelfLifeScreen(),
      binding: ShelfLifeBinding(),
      transition: Transition.fadeIn,
    ),
  ];
}
