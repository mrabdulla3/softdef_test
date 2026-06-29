class OrderModel {
  final String orderId;
  final String room;
  final String status;
  final String timer;
  final List<OrderItemModel> items;
  final bool isExpanded;

  const OrderModel({
    required this.orderId,
    required this.room,
    required this.status,
    required this.timer,
    this.items = const [],
    this.isExpanded = false,
  });

  OrderModel copyWith({
    String? orderId,
    String? room,
    String? status,
    String? timer,
    List<OrderItemModel>? items,
    bool? isExpanded,
  }) {
    return OrderModel(
      orderId: orderId ?? this.orderId,
      room: room ?? this.room,
      status: status ?? this.status,
      timer: timer ?? this.timer,
      items: items ?? this.items,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }
}

class OrderItemModel {
  final String itemName;
  final String quantity;
  final String? assignedTo;
  final String status; // 'Prepared' | 'Assign' | 'Preparing'

  const OrderItemModel({
    required this.itemName,
    required this.quantity,
    this.assignedTo,
    required this.status,
  });

  OrderItemModel copyWith({String? assignedTo, String? status}) {
    return OrderItemModel(
      itemName: itemName,
      quantity: quantity,
      assignedTo: assignedTo ?? this.assignedTo,
      status: status ?? this.status,
    );
  }
}
