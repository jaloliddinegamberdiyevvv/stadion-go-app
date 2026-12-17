import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:stadion_go_app/screens/store/cart_model.dart';
import 'package:stadion_go_app/screens/store/cart_screen.dart';
import 'package:stadion_go_app/screens/store/product_detail_screen.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  static const Color _primaryGreen = Color(0xFF00B52A);
  static const Color _darkText = Color(0xFF101D30);
  static const Color _mutedText = Color(0xFF667085);

  final TextEditingController _searchController = TextEditingController();

  int _selectedCategoryIndex = 0;
  String _searchQuery = '';

  final List<String> _categories = const [
    'Barchasi',
    'Formalar',
    'Oyoq kiyim',
    "To'plar",
  ];

  final List<_StoreProduct> _products = [
    _StoreProduct(
      id: 'p1',
      title: 'Real Madrid Formasi',
      price: "399 000 so'm",
      category: 'Formalar',
      image: 'assets/images/banner1.jpg',
      likeCount: 124,
    ),
    _StoreProduct(
      id: 'p2',
      title: 'Barcelona Formasi',
      price: "399 000 so'm",
      category: 'Formalar',
      image: 'assets/images/location_bc.jpg',
      likeCount: 98,
    ),
    _StoreProduct(
      id: 'p3',
      title: 'Nike Mercurial',
      price: "799 000 so'm",
      category: 'Oyoq kiyim',
      image: 'assets/images/banner1.jpg',
      likeCount: 215,
    ),
    _StoreProduct(
      id: 'p4',
      title: 'Adidas Al Rihla',
      price: "499 000 so'm",
      category: "To'plar",
      image: 'assets/images/location_bc.jpg',
      likeCount: 64,
    ),
    _StoreProduct(
      id: 'p5',
      title: 'Adidas Predator',
      price: "849 000 so'm",
      category: 'Oyoq kiyim',
      image: 'assets/images/location_bc.jpg',
      likeCount: 142,
    ),
    _StoreProduct(
      id: 'p6',
      title: "UCL Pro To'pi",
      price: "520 000 so'm",
      category: "To'plar",
      image: 'assets/images/banner1.jpg',
      likeCount: 87,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_StoreProduct> get _filteredProducts {
    final selectedCategory = _categories[_selectedCategoryIndex];
    final query = _searchQuery.trim().toLowerCase();

    return _products.where((product) {
      final matchesCategory =
          selectedCategory == 'Barchasi' ||
          product.category == selectedCategory;
      final matchesQuery =
          query.isEmpty ||
          product.title.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _selectCategory(int index) {
    if (_selectedCategoryIndex == index) return;
    setState(() {
      _selectedCategoryIndex = index;
    });
  }

  void _toggleFavorite(_StoreProduct product) {
    setState(() {
      product.isFavorite = !product.isFavorite;
      if (product.isFavorite) {
        product.likeCount++;
      } else {
        product.likeCount--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredProducts;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ======================================================
            // QIDIRUV MAYDONI (MAHSULOT QIDIRISH)
            // ======================================================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value;
                          });
                        },
                        cursorColor: const Color(0xFF00B52A),
                        cursorWidth: 2,
                        cursorRadius: const Radius.circular(4),
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.search,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF101D30),
                          letterSpacing: 0.1,
                          height: 1.3,
                        ),
                        selectionControls: MaterialTextSelectionControls(),
                        selectionHeightStyle: BoxHeightStyle.tight,
                        selectionWidthStyle: BoxWidthStyle.tight,
                        decoration: InputDecoration(
                          hintText: 'Mahsulot qidirish...',
                          hintStyle: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF929CAC),
                            letterSpacing: 0.1,
                          ),
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            size: 22,
                            color: Color(0xFF526174),
                          ),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? CupertinoButton(
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {
                                      _searchQuery = '';
                                    });
                                  },
                                  child: const Icon(
                                    Icons.close_rounded,
                                    color: Color(0xFF526174),
                                    size: 19,
                                  ),
                                )
                              : null,
                          filled: true,
                          fillColor: const Color(0xFFF6F8FB),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 13,
                          ),
                          prefixIconConstraints: const BoxConstraints(
                            minWidth: 46,
                            minHeight: 48,
                          ),
                          suffixIconConstraints: const BoxConstraints(
                            minWidth: 46,
                            minHeight: 48,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                              color: Color(0xFFE8EDF3),
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                              color: Color(0xFF00B52A),
                              width: 1.4,
                            ),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                              color: Color(0xFFE8EDF3),
                              width: 1,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                              color: Color(0xFFE53935),
                              width: 1.2,
                            ),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                              color: Color(0xFFE53935),
                              width: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    pressedOpacity: 0.82,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CartScreen(),
                        ),
                      );
                    },
                    child: ListenableBuilder(
                      listenable: CartManager.instance,
                      builder: (context, _) {
                        final count = CartManager.instance.totalCount;
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF6F8FB),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: const Color(0xFFE8EDF3),
                                  width: 1,
                                ),
                              ),
                              child: const Icon(
                                Icons.shopping_bag_outlined,
                                size: 22,
                                color: Color(0xFF101D30),
                              ),
                            ),
                            if (count > 0)
                              Positioned(
                                top: -4,
                                right: -4,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                    vertical: 2,
                                  ),
                                  constraints: const BoxConstraints(
                                    minWidth: 19,
                                    minHeight: 19,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _primaryGreen,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      count > 99 ? '99+' : '$count',
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        height: 1,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // ======================================================
            // KATEGORIYALAR (BARCHASI, FORMALAR, OYOQ KIYIM, TO'PLAR)
            // ======================================================
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                children: List.generate(_categories.length, (index) {
                  final isSelected = _selectedCategoryIndex == index;
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index == _categories.length - 1 ? 0 : 8,
                    ),
                    child: CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      pressedOpacity: 0.85,
                      onPressed: () => _selectCategory(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF00B52A)
                              : const Color(0xFFF6F8FB),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF00B52A)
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
                          _categories[index],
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

            // ======================================================
            // MAHSULOTLAR RO'YXATI (2 USTUNLI GRID)
            // ======================================================
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: _primaryGreen.withOpacity(0.10),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.search_off_rounded,
                                color: _primaryGreen,
                                size: 30,
                              ),
                            ),
                            const SizedBox(height: 14),
                            const Text(
                              'Mahsulot topilmadi',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: _darkText,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "Boshqa nom bilan qidirib ko'ring yoki barcha kategoriyalarni tanlang.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                color: _mutedText,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      physics: const BouncingScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 14,
                            childAspectRatio: 0.70,
                          ),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final product = filtered[index];
                        return _ProductCard(
                          product: product,
                          onFavoriteTap: () => _toggleFavorite(product),
                          onTap: () {
                            final sizes = product.category == 'Oyoq kiyim'
                                ? const ['39', '40', '41', '42', '43']
                                : product.category == "To'plar"
                                ? const ['4', '5']
                                : const ['XS', 'S', 'M', 'L', 'XL'];

                            final secondImage =
                                product.image == 'assets/images/banner1.jpg'
                                ? 'assets/images/location_bc.jpg'
                                : 'assets/images/banner1.jpg';

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailScreen(
                                  title: product.title,
                                  price: product.price,
                                  category: product.category,
                                  images: [
                                    product.image,
                                    secondImage,
                                    product.image,
                                  ],
                                  sizes: sizes,
                                  initialFavorite: product.isFavorite,
                                  description:
                                      "${product.title} — yorqin dizayn, qulay va yengil materialdan tayyorlangan. Futbol o'ynash, mashg'ulot va kundalik foydalanish uchun mos.",
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final _StoreProduct product;
  final VoidCallback onFavoriteTap;
  final VoidCallback onTap;

  const _ProductCard({
    required this.product,
    required this.onFavoriteTap,
    required this.onTap,
  });

  static const Color _primaryGreen = Color(0xFF00B52A);
  static const Color _darkText = Color(0xFF101D30);
  static const Color _borderColor = Color(0xFFE6ECF2);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _borderColor, width: 1.1),
        boxShadow: [
          BoxShadow(
            color: _darkText.withOpacity(0.05),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
          BoxShadow(
            color: _darkText.withOpacity(0.025),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Rasm, yumshoq gradient, kategoriya badge va yurakcha tugmasi
              Expanded(
                flex: 6,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      product.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFFF3F6F9),
                        child: const Center(
                          child: Icon(
                            Icons.sports_soccer_rounded,
                            size: 38,
                            color: _primaryGreen,
                          ),
                        ),
                      ),
                    ),

                    // Pastki yumshoq qorayuvchi gradient
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      height: 52,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.45),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Yurakcha va like soni pill tugmasi
                    Positioned(
                      top: 8,
                      right: 8,
                      child: CupertinoButton(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        onPressed: onFavoriteTap,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          height: 30,
                          padding: const EdgeInsets.symmetric(horizontal: 9),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.42),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.22),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                product.isFavorite
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                color: product.isFavorite
                                    ? const Color(0xFFFF3B30)
                                    : Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${product.likeCount}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: -0.1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Nomi va narxi
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 11, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        product.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: _darkText,
                          height: 1.25,
                          letterSpacing: -0.2,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _primaryGreen.withOpacity(0.09),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _primaryGreen.withOpacity(0.18),
                            width: 0.8,
                          ),
                        ),
                        child: Text(
                          product.price,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: _primaryGreen,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StoreProduct {
  final String id;
  final String title;
  final String price;
  final String category;
  final String image;
  int likeCount;
  bool isFavorite;

  _StoreProduct({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.image,
    required this.likeCount,
  }) : isFavorite = false;
}
