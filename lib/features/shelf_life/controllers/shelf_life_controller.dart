import 'package:get/get.dart';
import 'package:softdef_test/data/models/shift_item_model.dart';
import '../../../data/repositories/shelf_repository.dart';

class ShelfLifeController extends GetxController {
  final _repo = ShelfRepository();

  final RxList<ShelfItemModel> items = <ShelfItemModel>[].obs;
  final RxInt selectedBottomNavIndex = 3.obs;

  // Filter by type
  final RxString filterType = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadItems();
  }

  void _loadItems() {
    items.assignAll(_repo.getShelfItems());
  }

  void setFilter(String type) {
    filterType.value = type;
  }

  List<ShelfItemModel> get filteredItems {
    if (filterType.value == 'All') return items;
    return items.where((i) => i.itemType == filterType.value).toList();
  }

  void selectBottomNav(int index) {
    selectedBottomNavIndex.value = index;
  }
}
