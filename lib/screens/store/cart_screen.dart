import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stadion_go_app/screens/order/order_created_screen.dart';
import 'package:stadion_go_app/screens/order/order_model.dart';
import 'package:stadion_go_app/screens/store/cart_model.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  static const Color _primaryGreen = Color(0xFF00B52A);
  static const Color _darkText = Color(0xFF101D30);
  static const Color _mutedText = Color(0xFF667085);
  static const Color _borderColor = Color(0xFFE4EBF2);

  void _placeOrder(BuildContext context, CartManager cart) {
    if (cart.isEmpty) return;

    final now = DateTime.now();
    final formattedDate =
        '${now.day.toString().padLeft(2, '0')}.${now.month.toString().padLeft(2, '0')}.${now.year}';
    final firstItem = cart.items.first;
    final titleSummary = cart.items.length == 1
        ? '${firstItem.title} (${firstItem.size})'
        : '${firstItem.title} va yana ${cart.items.length - 1} ta';

    final newOrder = OrderManager.instance.addOrder(
      stadiumTitle: titleSummary,
      stadiumAddress: "StadionGo Do'kon",
      stadiumImage: firstItem.image,
      date: formattedDate,
      timeSlot: '${cart.totalCount} dona mahsulot',
      totalPrice: CartManager.formatPrice(cart.totalPrice),
      depositPrice: CartManager.formatPrice(cart.prepaymentAmount),
      remainingPrice: CartManager.formatPrice(cart.remainingAmount),
      isStoreOrder: true,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OrderCreatedScreen(order: newOrder),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: CartManager.instance,
      builder: (context, _) {
        final cart = CartManager.instance;

        return Scaffold(
          backgroundColor: const Color(0xFFFAFBFD),
          appBar: AppBar(
            backgroundColor: const Color(0xFFFAFBFD),
            surfaceTintColor: Colors.transparent,
            centerTitle: true,
            leading: CupertinoButton(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              onPressed: () => Navigator.of(context).pop(),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: _darkText,
                size: 18,
              ),
            ),
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Savat',
                  style: GoogleFonts.urbanist(
                    fontSize: 20,
                    color: _darkText,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (!cart.isEmpty) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF3),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFFABEFC6),
                        width: 0.9,
                      ),
                    ),
                    child: Text(
                      '${cart.totalCount}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0E8A25),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            actions: [
              if (!cart.isEmpty)
                CupertinoButton(
                  padding: const EdgeInsets.only(right: 16),
                  minimumSize: Size.zero,
                  onPressed: cart.clear,
                  child: const Icon(
                    Icons.delete_sweep_outlined,
                    color: _mutedText,
                    size: 22,
                  ),
                ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(height: 1, color: _borderColor),
            ),
          ),
          body: cart.isEmpty
              ? _buildEmptyState(context)
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  // physics: const BouncingScrollPhysics(),
                  itemCount: cart.items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = cart.items[index];
                    return _CartItemCard(
                      item: item,
                      onIncrement: () => cart.incrementQuantity(item.id),
                      onDecrement: () => cart.decrementQuantity(item.id),
                      onRemove: () => cart.removeItem(item.id),
                    );
                  },
                ),
          bottomNavigationBar: cart.isEmpty
              ? null
              : _buildBottomBar(context, cart),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF3),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFABEFC6), width: 1.2),
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                size: 40,
                color: _primaryGreen,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              "Savatingiz hozircha bo'sh",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: _darkText,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Do'kondan yoqtirgan mahsulotingizni tanlab savatga qo'shing",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w400,
                color: _mutedText,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, CartManager cart) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border.all(color: _borderColor, width: 1.1),
        boxShadow: [
          BoxShadow(
            color: _darkText.withOpacity(0.07),
            blurRadius: 20,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Jami:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: _darkText,
                    letterSpacing: -0.2,
                  ),
                ),
                Text(
                  CartManager.formatPrice(cart.totalPrice),
                  style: const TextStyle(
                    fontSize: 17.5,
                    fontWeight: FontWeight.w800,
                    color: _darkText,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Oldindan to'lov:",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: _mutedText,
                  ),
                ),
                Text(
                  CartManager.formatPrice(cart.prepaymentAmount),
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: _primaryGreen,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => _placeOrder(context, cart),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF00C830), _primaryGreen],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: _primaryGreen.withOpacity(0.32),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Buyurtma berish',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -0.1,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 19,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  const _CartItemCard({
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  static const Color _primaryGreen = Color(0xFF00B52A);
  static const Color _darkText = Color(0xFF101D30);
  static const Color _surfaceGray = Color(0xFFF6F8FB);
  static const Color _borderColor = Color(0xFFE4EBF2);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _borderColor),
        boxShadow: [
          BoxShadow(
            color: _darkText.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Rasm
          Container(
            width: 84,
            height: 84,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: _surfaceGray,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(
              item.image,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.sports_soccer_rounded,
                size: 32,
                color: _primaryGreen,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nomi, o'lcham va o'chirish
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: _darkText,
                              letterSpacing: -0.2,
                            ),
                          ),
                          const SizedBox(height: 2),
                          // O'lcham
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFECFDF3),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0xFFABEFC6),
                                width: 0.9,
                              ),
                            ),
                            child: Text(
                              "O'lcham: ${item.size}",
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0E8A25),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      onPressed: onRemove,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFEF3F2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.delete_outline_rounded,
                          size: 18,
                          color: Color(0xFFD92D20),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Narx va miqdor
                Row(
                  children: [
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          item.formattedLineTotal,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: _primaryGreen,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildStepper(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepper() {
    final canDecrement = item.quantity > 1;

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: _surfaceGray,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildStepButton(
            icon: Icons.remove_rounded,
            onPressed: canDecrement ? onDecrement : null,
            background: Colors.white,
            foreground: canDecrement ? _darkText : const Color(0xFFB8C0CC),
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 28),
            alignment: Alignment.center,
            child: Text(
              '${item.quantity}',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: _darkText,
              ),
            ),
          ),
          _buildStepButton(
            icon: Icons.add_rounded,
            onPressed: onIncrement,
            background: _primaryGreen,
            foreground: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildStepButton({
    required IconData icon,
    required VoidCallback? onPressed,
    required Color background,
    required Color foreground,
  }) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      onPressed: onPressed,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: foreground),
      ),
    );
  }
}
