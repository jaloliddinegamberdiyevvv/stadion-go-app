import 'package:flutter/foundation.dart';

enum OrderStatus {
  inProgress, // Jarayonda
  paid, // To'langan
  failed, // Muvaffaqiyatsiz
  cancelled, // Bekor qilindi
}

class OrderItem {
  final String id;
  final String stadiumTitle;
  final String stadiumAddress;
  final String stadiumImage;
  final String date;
  final String timeSlot;
  final String totalPrice;
  final String depositPrice;
  final String remainingPrice;
  final DateTime createdAt;
  final bool isStoreOrder;
  OrderStatus status;
  String? paymentMethod;

  static const Duration paymentWindow = Duration(minutes: 10);

  OrderItem({
    required this.id,
    required this.stadiumTitle,
    required this.stadiumAddress,
    required this.stadiumImage,
    required this.date,
    required this.timeSlot,
    required this.totalPrice,
    this.depositPrice = "20 000 so'm",
    required this.remainingPrice,
    required this.createdAt,
    this.isStoreOrder = false,
    this.status = OrderStatus.inProgress,
    this.paymentMethod,
  });

  String get statusText {
    switch (status) {
      case OrderStatus.inProgress:
        return 'Jarayonda';
      case OrderStatus.paid:
        return "To'langan";
      case OrderStatus.failed:
        return 'Muvaffaqiyatsiz';
      case OrderStatus.cancelled:
        return 'Bekor qilingan';
    }
  }

  DateTime get paymentDeadline => createdAt.add(paymentWindow);

  Duration get timeLeft {
    final left = paymentDeadline.difference(DateTime.now());
    if (left.isNegative) return Duration.zero;
    return left;
  }

  String get countdownLabel {
    final left = timeLeft;
    final minutes = left.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = left.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  bool get isPayable =>
      status == OrderStatus.inProgress && timeLeft > Duration.zero;
}

class OrderManager extends ChangeNotifier {
  static final OrderManager instance = OrderManager._internal();

  OrderManager._internal() {
    _orders.addAll([
      OrderItem(
        id: 'ORD-088',
        stadiumTitle: '109-maktab',
        stadiumAddress: 'Toshkent, Yunusobod',
        stadiumImage: 'assets/images/banner1.jpg',
        date: '18.11.2026',
        timeSlot: '18:00 — 19:00',
        totalPrice: "250 000 so'm",
        depositPrice: "20 000 so'm",
        remainingPrice: "240 000 so'm",
        createdAt: DateTime.now().subtract(const Duration(days: 12)),
        status: OrderStatus.paid,
        paymentMethod: 'Click',
      ),
      OrderItem(
        id: 'ORD-074',
        stadiumTitle: 'Tabiiy stadion',
        stadiumAddress: 'Tashkent, Yunusobod',
        stadiumImage: 'assets/images/location_bc.jpg',
        date: '02.11.2026',
        timeSlot: '16:00 — 17:00',
        totalPrice: "370 000 so'm",
        depositPrice: "20 000 so'm",
        remainingPrice: "360 000 so'm",
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
        status: OrderStatus.cancelled,
      ),
    ]);
  }

  final List<OrderItem> _orders = [];

  List<OrderItem> get orders => List.unmodifiable(_orders);

  List<OrderItem> get activeStadiumOrders {
    final items = _orders
        .where((order) => !order.isStoreOrder && order.status == OrderStatus.inProgress)
        .toList();
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  List<OrderItem> get historyStadiumOrders {
    final items = _orders
        .where((order) => !order.isStoreOrder && order.status != OrderStatus.inProgress)
        .toList();
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  OrderItem addOrder({
    required String stadiumTitle,
    required String stadiumAddress,
    required String stadiumImage,
    required String date,
    required String timeSlot,
    required String totalPrice,
    String depositPrice = "20 000 so'm",
    required String remainingPrice,
    bool isStoreOrder = false,
  }) {
    final newOrder = OrderItem(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch % 10000}',
      stadiumTitle: stadiumTitle,
      stadiumAddress: stadiumAddress,
      stadiumImage: stadiumImage,
      date: date,
      timeSlot: timeSlot,
      totalPrice: totalPrice,
      depositPrice: depositPrice,
      remainingPrice: remainingPrice,
      createdAt: DateTime.now(),
      isStoreOrder: isStoreOrder,
      status: OrderStatus.inProgress,
    );
    _orders.insert(0, newOrder);
    notifyListeners();
    return newOrder;
  }

  void payOrder(String orderId, String method) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1 || !_orders[index].isPayable) return;
    _orders[index].status = OrderStatus.paid;
    _orders[index].paymentMethod = method;
    notifyListeners();
  }

  void cancelOrder(String orderId) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1 || _orders[index].status != OrderStatus.inProgress) return;
    _orders[index].status = OrderStatus.cancelled;
    notifyListeners();
  }

  void expireDueOrders() {
    final now = DateTime.now();
    var changed = false;
    for (final order in _orders) {
      if (order.isStoreOrder) continue;
      if (order.status != OrderStatus.inProgress) continue;
      if (now.isBefore(order.paymentDeadline)) continue;
      order.status = OrderStatus.failed;
      changed = true;
    }
    if (changed) notifyListeners();
  }

  void failOrder(String orderId) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1 && _orders[index].status == OrderStatus.inProgress) {
      _orders[index].status = OrderStatus.failed;
      notifyListeners();
    }
  }
}
