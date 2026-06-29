import 'package:get/get.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repositories/order_repository.dart';

class LiveOrdersController extends GetxController {
  final _repo = OrderRepository();

  final RxList<OrderModel> orders = <OrderModel>[].obs;
  final RxInt selectedTab = 0.obs; // 0 = Running, 1 = Ala Carte
  final RxInt selectedBottomNavIndex = 3.obs;

  @override
  void onInit() {
    super.onInit();
    _loadOrders();
  }

  void _loadOrders() {
    orders.assignAll(_repo.getRunningOrders());
  }

  void switchTab(int index) {
    selectedTab.value = index;
    if (index == 0) {
      orders.assignAll(_repo.getRunningOrders());
    } else {
      orders.assignAll(_repo.getAlaCarteOrders());
    }
  }

  void toggleExpand(int index) {
    if (index < 0 || index >= orders.length) return;
    final order = orders[index];
    orders[index] = order.copyWith(isExpanded: !order.isExpanded);
  }

  void cancelOrder(int index) {
    if (index < 0 || index >= orders.length) return;
    orders.removeAt(index);
  }

  void assignItem(int orderIndex, int itemIndex) {
    if (orderIndex < 0 || orderIndex >= orders.length) return;
    final order = orders[orderIndex];
    if (itemIndex < 0 || itemIndex >= order.items.length) return;

    final updatedItems = List<OrderItemModel>.from(order.items);
    updatedItems[itemIndex] = updatedItems[itemIndex].copyWith(
      status: 'Assigned',
      assignedTo: 'Me',
    );
    orders[orderIndex] = order.copyWith(items: updatedItems);
  }

  void selectBottomNav(int index) {
    selectedBottomNavIndex.value = index;
  }
}
