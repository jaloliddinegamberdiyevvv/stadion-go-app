import 'package:flutter/foundation.dart';

/// Pastki menyu indeksi. Boshqa ekranlar "Buyurtma" tabiga shu orqali o'tadi.
class AppTabs {
  static final index = ValueNotifier<int>(0);

  static void open(int value) {
    index.value = value;
  }
}