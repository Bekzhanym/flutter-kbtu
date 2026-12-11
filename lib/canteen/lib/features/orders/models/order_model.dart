import 'package:kbtu_canteen/core/json/json_path_exception.dart';
import 'package:kbtu_canteen/core/json/json_read.dart';
import 'package:kbtu_canteen/features/orders/models/order_status.dart';

class Order {
  const Order({
    required this.id,
    required this.mealId,
    required this.quantity,
    required this.pickupAt,
    required this.status,
    required this.createdAt,
    this.comment,
  });

  Order.draft({
    required this.mealId,
    required this.quantity,
    required this.pickupAt,
    required this.createdAt,
    this.comment,
  }) : id = '',
       status = OrderStatus.placed;

  final String id;
  final String mealId;
  final int quantity;
  final DateTime pickupAt;
  final String? comment;
  final OrderStatus status;
  final DateTime createdAt;

  bool get isDraft => id.isEmpty;

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json.req<String>('id'),
    mealId: json.req<String>('mealId'),
    quantity: json.integer('quantity'),
    pickupAt: json.date('pickupAt').toLocal(),
    comment: json.opt<String>('comment'),
    status: _status(json.req<String>('status')),
    createdAt: json.date('createdAt').toLocal(),
  );

  Map<String, dynamic> toJson() => {
    if (!isDraft) 'id': id,
    'mealId': mealId,
    'quantity': quantity,
    'pickupAt': pickupAt.toUtc().toIso8601String(),
    'comment': comment,
    'status': status.name,
    'createdAt': createdAt.toUtc().toIso8601String(),
  };

  Order copyWith({
    int? quantity,
    DateTime? pickupAt,
    String? Function()? comment,
    OrderStatus? status,
  }) => Order(
    id: id,
    mealId: mealId,
    quantity: quantity ?? this.quantity,
    pickupAt: pickupAt ?? this.pickupAt,
    comment: comment == null ? this.comment : comment(),
    status: status ?? this.status,
    createdAt: createdAt,
  );

  @override
  bool operator ==(Object other) =>
      other is Order &&
      other.id == id &&
      other.quantity == quantity &&
      other.pickupAt == pickupAt &&
      other.comment == comment &&
      other.status == status;

  @override
  int get hashCode => Object.hash(id, quantity, pickupAt, comment, status);

  @override
  String toString() => 'Order#$id($mealId ×$quantity, ${status.name})';
}

OrderStatus _status(String name) =>
    OrderStatus.values.asNameMap()[name] ??
    (throw JsonPathException('status', 'unknown status "$name"'));
