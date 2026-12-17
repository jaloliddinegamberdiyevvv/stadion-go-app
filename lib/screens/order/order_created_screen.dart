import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:stadion_go_app/navigation/app_tabs.dart';
import 'package:stadion_go_app/screens/order/order_model.dart';
import 'package:stadion_go_app/screens/order/order_sheets.dart';

class OrderCreatedScreen extends StatelessWidget {
  final OrderItem order;

  const OrderCreatedScreen({super.key, required this.order});

  static const Color _primaryGreen = Color(0xFF00B52A);
  static const Color _darkText = Color(0xFF101D30);
  static const Color _mutedText = Color(0xFF667085);
  static const Color _borderColor = Color(0xFFE8EDF3);

  void _openOrders(BuildContext context) {
    Navigator.of(context).popUntil((route) => route.isFirst);
    AppTabs.open(1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: OrderManager.instance,
      builder: (context, _) => Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  children: [
                    // ======================================================
                    // YUQORI ORQAGA QAYTISH TUGMASI (APPBARSIZ)
                    // ======================================================
                    Align(
                      alignment: Alignment.centerLeft,
                      child: CupertinoButton(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        onPressed: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: _borderColor, width: 1.2),
                            boxShadow: [
                              BoxShadow(
                                color: _darkText.withOpacity(0.04),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: _darkText,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),

                    // ======================================================
                    // PREMIUM SUCCESS BADGE
                    // ======================================================
                    Container(
                      width: 108,
                      height: 108,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _primaryGreen.withOpacity(0.08),
                      ),
                      child: Center(
                        child: Container(
                          width: 82,
                          height: 82,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _primaryGreen.withOpacity(0.16),
                          ),
                          child: Center(
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _primaryGreen,
                                boxShadow: [
                                  BoxShadow(
                                    color: _primaryGreen.withOpacity(0.30),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 34,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Sarlavha
                    const Text(
                      'Buyurtma yaratildi',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: _darkText,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      order.isStoreOrder
                          ? "Buyurtmangiz qabul qilindi. To'lovni yakunlash uchun\nquyidagi tugmadan foydalaning."
                          : "Joyingiz band qilindi. To'lovni yakunlash uchun\nquyidagi tugmadan foydalaning.",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13.5,
                        height: 1.45,
                        fontWeight: FontWeight.w400,
                        color: _mutedText,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ======================================================
                    // PREMIUM RECEIPT CARD
                    // ======================================================
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: _borderColor, width: 1.2),
                        boxShadow: [
                          BoxShadow(
                            color: _darkText.withOpacity(0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Stadion header + Holat badge
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  order.stadiumImage,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: _primaryGreen.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(
                                      Icons.sports_soccer_rounded,
                                      color: _primaryGreen,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      order.stadiumTitle,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: _darkText,
                                        letterSpacing: -0.2,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.location_on_outlined,
                                          size: 14,
                                          color: _mutedText,
                                        ),
                                        const SizedBox(width: 3),
                                        Expanded(
                                          child: Text(
                                            order.stadiumAddress,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w500,
                                              color: _mutedText,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: _primaryGreen.withOpacity(0.10),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        color: _primaryGreen,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      order.statusText,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: _primaryGreen,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Divider(
                              color: Color(0xFFEAECF0),
                              thickness: 1,
                              height: 1,
                            ),
                          ),

                          // Bron tafsilotlari
                          _buildDetailRow(
                            icon: Icons.calendar_today_rounded,
                            title: 'Sana',
                            value: order.date,
                          ),
                          const SizedBox(height: 14),
                          _buildDetailRow(
                            icon: order.isStoreOrder
                                ? Icons.shopping_bag_outlined
                                : Icons.access_time_rounded,
                            title: order.isStoreOrder ? 'Miqdor' : 'Soat',
                            value: order.timeSlot,
                          ),
                          const SizedBox(height: 14),
                          _buildDetailRow(
                            icon: Icons.payments_outlined,
                            title: 'Jami summa',
                            value: order.totalPrice,
                          ),
                          if (!order.isStoreOrder) ...[
                            const SizedBox(height: 14),
                            _buildDetailRow(
                              icon: Icons.account_balance_wallet_outlined,
                              title: "Stadionda to'laysiz",
                              value: order.remainingPrice,
                            ),
                          ],

                          const SizedBox(height: 16),

                          // Hozir to'lanadigan summa (Highlight box)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 13,
                            ),
                            decoration: BoxDecoration(
                              color: _primaryGreen.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: _primaryGreen.withOpacity(0.22),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Row(
                                  children: [
                                    Icon(
                                      Icons.verified_outlined,
                                      size: 18,
                                      color: _primaryGreen,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      "Hozir to'laysiz",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: _darkText,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  order.depositPrice,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: _primaryGreen,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ======================================================
            // PASTKI TUGMALAR (STICKY BOTTOM BAR)
            // ======================================================
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: const Border(
                  top: BorderSide(color: Color(0xFFF2F4F7), width: 1),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 1. To'lov qilish tugmasi
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: order.isPayable
                        ? () => showStadiumPaymentSheet(context, order)
                        : null,
                    child: Container(
                      width: double.infinity,
                      height: 54,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF00C830), Color(0xFF00B52A)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFF00B52A).withOpacity(0.32),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.lock_outline_rounded,
                            color: Colors.white,
                            size: 19,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            order.isPayable ? "To'lov qilish" : order.statusText,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // 2. Buyurtmalarga o'tish tugmasi
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => _openOrders(context),
                    child: Container(
                      width: double.infinity,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _darkText.withOpacity(0.14),
                          width: 1.5,
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          "Buyurtmalarga o'tish",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: _darkText,
                            letterSpacing: -0.1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: const Color(0xFFF6F8FA),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(icon, size: 16, color: _darkText),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: _mutedText,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            color: _darkText,
            letterSpacing: -0.1,
          ),
        ),
      ],
    );
  }
}
