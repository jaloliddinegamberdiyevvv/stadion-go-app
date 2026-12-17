import 'package:flutter/foundation.dart';

class CartItem {
  final String id;
  final String title;
  final String image;
  final String size;
  final int unitPrice;
  int quantity;

  CartItem({
    required this.id,
    required this.title,
    required this.image,
    required this.size,
    required this.unitPrice,
    this.quantity = 1,
  });

  int get lineTotal => unitPrice * quantity;

  String get formattedUnitPrice => CartManager.formatPrice(unitPrice);
  String get formattedLineTotal => CartManager.formatPrice(lineTotal);
}

class CartManager extends ChangeNotifier {
  static final CartManager instance = CartManager._internal();

  CartManager._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get totalCount => _items.fold(0, (sum, item) => sum + item.quantity);

  int get totalPrice => _items.fold(0, (sum, item) => sum + item.lineTotal);

  static const int prepaymentPerItem = 10000;

  int get prepaymentAmount => totalCount * prepaymentPerItem;

  int get remainingAmount {
    final remaining = totalPrice - prepaymentAmount;
    return remaining < 0 ? 0 : remaining;
  }

  static int parsePrice(String priceText) {
    final digitsOnly = priceText.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(digitsOnly) ?? 0;
  }

  static String formatPrice(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) {
        buffer.write(' ');
      }
      buffer.write(str[i]);
    }
    return "${buffer.toString()} so'm";
  }

  void addItem({
    required String title,
    required String image,
    required String size,
    required String priceText,
    int quantity = 1,
  }) {
    final parsedPrice = parsePrice(priceText);
    final key = '${title}_$size';

    final existingIndex = _items.indexWhere((item) => item.id == key);
    if (existingIndex != -1) {
      _items[existingIndex].quantity = quantity;
    } else {
      _items.insert(
        0,
        CartItem(
          id: key,
          title: title,
          image: image,
          size: size,
          unitPrice: parsedPrice,
          quantity: quantity,
        ),
      );
    }
    notifyListeners();
  }

  void incrementQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1 && _items[index].quantity > 1) {
      _items[index].quantity--;
      notifyListeners();
    }
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clear() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}
