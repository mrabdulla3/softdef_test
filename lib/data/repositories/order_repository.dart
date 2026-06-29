import '../models/order_model.dart';

class OrderRepository {
  List<OrderModel> getRunningOrders() {
    return [
      OrderModel(
        orderId: '10098',
        room: 'A-101',
        status: 'Preparing',
        timer: '29:38',
        isExpanded: true,
        items: const [
          OrderItemModel(
            itemName: 'Butter Chicken',
            quantity: '2×500g',
            assignedTo: 'Rahul K.',
            status: 'Prepared',
          ),
          OrderItemModel(
            itemName: 'Butter Chicken',
            quantity: '2×500g',
            assignedTo: 'Rahul K.',
            status: 'Prepared',
          ),
          OrderItemModel(
            itemName: 'Butter Chicken',
            quantity: '2×500g',
            assignedTo: null,
            status: 'Assign',
          ),
        ],
      ),
      const OrderModel(
        orderId: '10098',
        room: 'A-101',
        status: 'Preparing',
        timer: '29:38',
      ),
      const OrderModel(
        orderId: '10098',
        room: 'A-101',
        status: 'Preparing',
        timer: '29:38',
      ),
      const OrderModel(
        orderId: '10098',
        room: 'A-101',
        status: 'Preparing',
        timer: '29:38',
      ),
      const OrderModel(
        orderId: '10098',
        room: 'A-101',
        status: 'Preparing',
        timer: '29:38',
      ),
      const OrderModel(
        orderId: '10098',
        room: 'A-101',
        status: 'Preparing',
        timer: '29:38',
      ),
    ];
  }

  List<OrderModel> getAlaCarteOrders() {
    return [
      const OrderModel(
        orderId: '10099',
        room: 'B-202',
        status: 'Preparing',
        timer: '15:00',
        items: [
          OrderItemModel(
            itemName: 'Paneer Tikka',
            quantity: '1×250g',
            assignedTo: 'Amit S.',
            status: 'Prepared',
          ),
        ],
      ),
      const OrderModel(
        orderId: '10100',
        room: 'C-305',
        status: 'Preparing',
        timer: '22:10',
      ),
    ];
  }
}
