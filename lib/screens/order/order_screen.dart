import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:stadion_go_app/screens/order/order_model.dart';

// Buyurtma filterlari
enum _OrderFilter { active, completed, cancelled }

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  // Asosiy ranglar
  static const Color _primaryGreen = Color(0xFF00B52A);
  static const Color _darkText = Color(0xFF101D30);

  _OrderFilter _filter = _OrderFilter.active;

  // Buyurtmalarni filter qilish
  bool _matches(OrderItem order) {
    switch (_filter) {
      case _OrderFilter.active:
        return order.status == OrderStatus.inProgress ||
            order.status == OrderStatus.failed;

      case _OrderFilter.completed:
        return order.status == OrderStatus.paid;

      case _OrderFilter.cancelled:
        return order.status == OrderStatus.cancelled;
    }
  }

  // Faol buyurtmalar soni
  int _activeCount(List<OrderItem> orders) {
    return orders
        .where(
          (order) =>
              order.status == OrderStatus.inProgress ||
              order.status == OrderStatus.failed,
        )
        .length;
  }

  // Filter nomlari
  String _label(_OrderFilter filter, int activeCount) {
    switch (filter) {
      case _OrderFilter.active:
        return 'Faol ($activeCount)';

      case _OrderFilter.completed:
        return 'Yakunlangan';

      case _OrderFilter.cancelled:
        return 'Bekor qilingan';
    }
  }

  // Bo'sh holat uchun matn
  String get _emptyTitle {
    switch (_filter) {
      case _OrderFilter.active:
        return "Faol buyurtmalar yo'q";

      case _OrderFilter.completed:
        return "Yakunlangan buyurtmalar yo'q";

      case _OrderFilter.cancelled:
        return "Bekor qilingan buyurtmalar yo'q";
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListenableBuilder(
        listenable: OrderManager.instance,
        builder: (context, _) {
          // Faqat stadion buyurtmalarini olish
          final orders = OrderManager.instance.orders
              .where((order) => !order.isStoreOrder)
              .toList();

          final activeCount = _activeCount(orders);
          final filtered = orders.where(_matches).toList();

          const filters = _OrderFilter.values;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Filter tugmalari
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                child: Row(
                  children: List.generate(filters.length, (index) {
                    final filter = filters[index];
                    final isSelected = _filter == filter;

                    return Padding(
                      padding: EdgeInsets.only(
                        right: index == filters.length - 1 ? 0 : 8,
                      ),
                      child: CupertinoButton(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        pressedOpacity: 0.85,
                        onPressed: () {
                          if (_filter == filter) return;

                          setState(() => _filter = filter);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutCubic,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? _primaryGreen
                                : const Color(0xFFF6F8FB),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected
                                  ? _primaryGreen
                                  : const Color(0xFFE8EDF3),
                              width: 1.2,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.06),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ]
                                : null,
                          ),
                          child: Text(
                            _label(filter, activeCount),
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                              color: isSelected ? Colors.white : _darkText,
                              letterSpacing: -0.1,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 8),

              // Buyurtmalar ro'yxati
              Expanded(
                child: filtered.isEmpty
                    ? _EmptyOrders(title: _emptyTitle)
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        physics: const BouncingScrollPhysics(),
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          return _OrderCard(order: filtered[index]);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ======================================================
// BO'SH BUYURTMALAR HOLATI
// ======================================================

class _EmptyOrders extends StatelessWidget {
  final String title;

  const _EmptyOrders({required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFF00B52A).withOpacity(0.10),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.receipt_long_rounded,
                color: Color(0xFF00B52A),
                size: 30,
              ),
            ),

            const SizedBox(height: 14),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF101D30),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// BUYURTMA CARD
// ======================================================

class _OrderCard extends StatelessWidget {
  final OrderItem order;

  const _OrderCard({required this.order});

  // Ranglar
  static const Color _darkText = Color(0xFF101D30);
  static const Color _green = Color(0xFF00B52A);

  // Bekor qilish mumkinmi?
  bool get _canCancel =>
      order.status == OrderStatus.inProgress ||
      order.status == OrderStatus.failed;

  // Sana formatlash
  String get _dateLabel {
    final parsed = _parseDate(order.date);

    if (parsed == null) return order.date;

    const months = [
      'yanvar',
      'fevral',
      'mart',
      'aprel',
      'may',
      'iyun',
      'iyul',
      'avgust',
      'sentabr',
      'oktabr',
      'noyabr',
      'dekabr',
    ];

    const weekdays = ['', 'Dush', 'Sesh', 'Chor', 'Pay', 'Jum', 'Shan', 'Yak'];

    return '${parsed.day}-${months[parsed.month - 1]}, '
        '${weekdays[parsed.weekday]}';
  }

  // Sanani DateTime formatiga o'tkazish
  DateTime? _parseDate(String value) {
    final iso = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(value);

    if (iso != null) {
      return DateTime(
        int.parse(iso.group(1)!),
        int.parse(iso.group(2)!),
        int.parse(iso.group(3)!),
      );
    }

    final dotted = RegExp(r'^(\d{2})\.(\d{2})\.(\d{4})$').firstMatch(value);

    if (dotted != null) {
      return DateTime(
        int.parse(dotted.group(3)!),
        int.parse(dotted.group(2)!),
        int.parse(dotted.group(1)!),
      );
    }

    return null;
  }

  // Vaqt va davomiylikni hisoblash
  String get _timeLabel {
    final match = RegExp(
      r'(\d{1,2}):(\d{2})\s*[-–—]\s*(\d{1,2}):(\d{2})',
    ).firstMatch(order.timeSlot);

    if (match == null) return order.timeSlot;

    final startH = int.parse(match.group(1)!);
    final startM = int.parse(match.group(2)!);
    final endH = int.parse(match.group(3)!);
    final endM = int.parse(match.group(4)!);

    var minutes = (endH * 60 + endM) - (startH * 60 + startM);

    if (minutes <= 0) {
      minutes += 24 * 60;
    }

    final hours = minutes / 60;

    final duration = hours == hours.roundToDouble()
        ? '${hours.round()} soat'
        : '${hours.toStringAsFixed(1)} soat';

    final start =
        '${startH.toString().padLeft(2, '0')}:'
        '${startM.toString().padLeft(2, '0')}';

    final end =
        '${endH.toString().padLeft(2, '0')}:'
        '${endM.toString().padLeft(2, '0')}';

    return '$start – $end ($duration)';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Asosiy card
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.white, Color(0xFFFCFDFF)],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE4EBF2), width: 1.15),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF101D30).withOpacity(0.055),
                blurRadius: 20,
                spreadRadius: -1,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: Color(0xFF101D30).withOpacity(0.025),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stadion rasmi va badge
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(19),
                    ),
                    child: Image.asset(
                      order.stadiumImage,
                      width: double.infinity,
                      height: 142,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        width: double.infinity,
                        height: 142,
                        color: const Color(0xFFF6F8FB),
                        child: const Icon(
                          Icons.sports_soccer_rounded,
                          color: _green,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Ma'lumotlar qismi
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Stadion nomi
                    Text(
                      order.stadiumTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: _darkText,
                        letterSpacing: -0.25,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // Sana
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_month_rounded,
                          size: 16,
                          color: _darkText,
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            _dateLabel,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: _darkText,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 7),

                    // Vaqt
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          size: 19,
                          color: _darkText,
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            _timeLabel,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: _darkText,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // Narx va bekor qilish
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0xFF00B52A).withOpacity(0.12),
                                Color(0xFF00B52A).withOpacity(0.06),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(
                              color: Color(0xFF00B52A).withOpacity(0.22),
                              width: 0.9,
                            ),
                          ),
                          child: Text(
                            order.totalPrice,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF00B52A),
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),

                        if (_canCancel)
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            pressedOpacity: 0.7,
                            onPressed: () {
                              OrderManager.instance.cancelOrder(order.id);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 17,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: const Color(0xFFDCE2EA),
                                  width: 1.2,
                                ),
                              ),
                              child: const Text(
                                'Bekor qilish',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: _darkText,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
