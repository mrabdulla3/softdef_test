import 'package:softdef_test/data/models/shift_item_model.dart';

class ShelfRepository {
  List<ShelfItemModel> getShelfItems() {
    return const [
      ShelfItemModel(
        itemId: 'IN01',
        itemName: 'Tomato',
        itemType: 'Vegetables',
        preservation: 'Refrigerator',
      ),
      ShelfItemModel(
        itemId: 'IN01',
        itemName: 'Cheese',
        itemType: 'Dairy',
        preservation: 'Deep Freezer',
      ),
      ShelfItemModel(
        itemId: 'IN01',
        itemName: 'Rice',
        itemType: 'Grocery',
        preservation: 'Dry',
      ),
      ShelfItemModel(
        itemId: 'IN01',
        itemName: 'Tomato',
        itemType: 'Vegetables',
        preservation: 'Refrigerator',
      ),
      ShelfItemModel(
        itemId: 'IN01',
        itemName: 'Tomato',
        itemType: 'Vegetables',
        preservation: 'Refrigerator',
      ),
      ShelfItemModel(
        itemId: 'IN01',
        itemName: 'Tomato',
        itemType: 'Vegetables',
        preservation: 'Refrigerator',
      ),
      ShelfItemModel(
        itemId: 'IN01',
        itemName: 'Tomato',
        itemType: 'Vegetables',
        preservation: 'Refrigerator',
      ),
    ];
  }
}
