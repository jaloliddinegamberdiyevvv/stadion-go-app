import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:stadion_go_app/screens/store/cart_model.dart';
import 'package:stadion_go_app/screens/store/cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final String title;
  final String price;
  final String category;
  final List<String> images;
  final String description;
  final List<String> sizes;
  final String depositText;
  final bool initialFavorite;

  const ProductDetailScreen({
    super.key,
    required this.title,
    required this.price,
    required this.category,
    this.images = const [
      'assets/images/banner1.jpg',
      'assets/images/location_bc.jpg',
      'assets/images/banner1.jpg',
    ],
    this.description =
        "Yuqori sifatli, qulay va yengil materialdan tayyorlangan. Mashg'ulot, o'yin va kundalik kiyish uchun juda mos.",
    this.sizes = const ['XS', 'S', 'M', 'L', 'XL'],
    this.depositText = "Oldindan to'lov: 10 000 so'm",
    this.initialFavorite = false,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  static const Color _primaryGreen = Color(0xFF00B52A);
  static const Color _darkText = Color(0xFF101D30);
  static const Color _mutedText = Color(0xFF667085);
  static const Color _surfaceGray = Color(0xFFF6F8FB);
  static const Color _borderColor = Color(0xFFE4EBF2);

  late final PageController _pageController;
  Timer? _autoSlideTimer;

  int _selectedImageIndex = 0;
  int _selectedSizeIndex = 0;
  int _quantity = 1;
  bool _isUserScrolling = false;
  late bool _isFavorite;

  static const Duration _autoSlideDuration = Duration(seconds: 4);
  static const Duration _animationDuration = Duration(milliseconds: 600);
  static const Curve _animationCurve = Curves.easeInOutCubic;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.initialFavorite;
    _selectedSizeIndex = widget.sizes.length > 2 ? 2 : 0;
    _pageController = PageController();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _autoSlideTimer?.cancel();
    final imagesCount = widget.images.isNotEmpty ? widget.images.length : 1;
    if (imagesCount <= 1) return;

    _autoSlideTimer = Timer.periodic(_autoSlideDuration, (_) {
      if (!mounted || !_pageController.hasClients || _isUserScrolling) return;

      final nextIndex = (_selectedImageIndex + 1) % imagesCount;
      _pageController.animateToPage(
        nextIndex,
        duration: _animationDuration,
        curve: _animationCurve,
      );
    });
  }

  void _stopAutoSlide() {
    _autoSlideTimer?.cancel();
    _autoSlideTimer = null;
  }

  @override
  void dispose() {
    _stopAutoSlide();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final imagesList = widget.images.isNotEmpty
        ? widget.images
        : const ['assets/images/banner1.jpg'];

    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFD),
      body: Stack(
        children: [
          SafeArea(
            top: false,
            bottom: false,
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // 1. ANIMATSIYALI RASM SLAYDERI + THUMBNAILS
                _buildImageHeader(imagesList),

                // 2. MAHSULOT MA'LUMOTLARI
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      // Mahsulot nomi
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 22.5,
                          fontWeight: FontWeight.w800,
                          color: _darkText,
                          letterSpacing: -0.45,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Narx va oldindan to'lov kartasi
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Colors.white, Color(0xFFFAFCFB)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: _borderColor, width: 1.15),
                          boxShadow: [
                            BoxShadow(
                              color: _darkText.withOpacity(0.045),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                            BoxShadow(
                              color: _primaryGreen.withOpacity(0.04),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0xFFECFDF3),
                                        Color(0xFFD1FADF),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: const Color(0xFFABEFC6),
                                      width: 1,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.payments_rounded,
                                    color: Color(0xFF0E8A25),
                                    size: 21,
                                  ),
                                ),
                                const SizedBox(width: 13),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Mahsulot narxi',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: _mutedText,
                                          letterSpacing: 0.1,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        widget.price,
                                        style: const TextStyle(
                                          fontSize: 21,
                                          fontWeight: FontWeight.w800,
                                          color: _darkText,
                                          letterSpacing: -0.4,
                                          height: 1.15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFDF3),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFFABEFC6),
                                  width: 0.9,
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.verified_user_rounded,
                                    size: 15,
                                    color: Color(0xFF0E8A25),
                                  ),
                                  const SizedBox(width: 7),
                                  Expanded(
                                    child: Text(
                                      widget.depositText,
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0E8A25),
                                        letterSpacing: -0.1,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // ======================================================
                      // O'LCHAM TANLASH KARTASI (XS, S, M, L, XL)
                      // ======================================================
                      if (widget.sizes.isNotEmpty) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: _borderColor, width: 1.1),
                            boxShadow: [
                              BoxShadow(
                                color: _darkText.withOpacity(0.035),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "O'lcham",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: _darkText,
                                      letterSpacing: -0.2,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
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
                                      "Tanlangan: ${widget.sizes[_selectedSizeIndex]}",
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0E8A25),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: List.generate(widget.sizes.length, (
                                  index,
                                ) {
                                  final isSelected =
                                      _selectedSizeIndex == index;
                                  return CupertinoButton(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    onPressed: () {
                                      setState(() {
                                        _selectedSizeIndex = index;
                                      });
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 200,
                                      ),
                                      curve: Curves.easeOutCubic,
                                      height: 40,
                                      constraints: const BoxConstraints(
                                        minWidth: 50,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: isSelected
                                            ? const LinearGradient(
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                                colors: [
                                                  Color(0xFF00C830),
                                                  _primaryGreen,
                                                ],
                                              )
                                            : null,
                                        color: isSelected ? null : _surfaceGray,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: isSelected
                                              ? _primaryGreen
                                              : _borderColor,
                                          width: 1.1,
                                        ),
                                        boxShadow: isSelected
                                            ? [
                                                BoxShadow(
                                                  color: _primaryGreen
                                                      .withOpacity(0.24),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 3),
                                                ),
                                              ]
                                            : null,
                                      ),
                                      child: Center(
                                        widthFactor: 1,
                                        child: Text(
                                          widget.sizes[index],
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 14,
                                            height: 1.0,
                                            fontWeight: FontWeight.w700,
                                            color: isSelected
                                                ? Colors.white
                                                : _darkText,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),
                      ],

                      // ======================================================
                      // TAVSIF (StadiumDetailScreen uslubida)
                      // ======================================================
                      const Text(
                        'Tavsif',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: _darkText,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.description,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: _mutedText,
                          height: 1.55,
                        ),
                      ),

                      const SizedBox(height: 116),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ======================================================
          // PASTKI STICKY PANEL (MIQDOR VA SAVATGA O'TISH)
          // ======================================================
          Positioned(left: 0, right: 0, bottom: 0, child: _buildBottomBar()),
        ],
      ),
    );
  }

  Widget _buildImageHeader(List<String> images) {
    final screenHeight = MediaQuery.of(context).size.height;
    final topPadding = MediaQuery.of(context).padding.top;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            SizedBox(
              height: screenHeight * 0.38,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
                child: NotificationListener<ScrollNotification>(
                  onNotification: (notification) {
                    if (notification is ScrollStartNotification &&
                        notification.dragDetails != null) {
                      _isUserScrolling = true;
                      _stopAutoSlide();
                    } else if (notification is ScrollEndNotification) {
                      if (_isUserScrolling) {
                        _isUserScrolling = false;
                        _startAutoSlide();
                      }
                    }
                    return false;
                  },
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: images.length,
                    physics: const BouncingScrollPhysics(),
                    onPageChanged: (index) {
                      setState(() {
                        _selectedImageIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Image.asset(
                        images[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (_, __, ___) => Container(
                          color: _surfaceGray,
                          child: const Center(
                            child: Icon(
                              Icons.sports_soccer_rounded,
                              size: 64,
                              color: _primaryGreen,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // Yuqori qoramtir gradient
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: topPadding + 65,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.50),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Yuqori tugmalar: Orqaga qaytish va Yurakcha
            Positioned(
              top: topPadding + 8,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => Navigator.pop(context),
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.38),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.22),
                          width: 1,
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      setState(() {
                        _isFavorite = !_isFavorite;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.38),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.22),
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          _isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: _isFavorite
                              ? const Color(0xFFFF3B30)
                              : Colors.white,
                          size: 21,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // Kichik preview rasmlar (Thumbnails)
        if (images.length > 1)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: List.generate(images.length, (index) {
                final isSelected = _selectedImageIndex == index;
                return GestureDetector(
                  onTap: () {
                    _pageController.animateToPage(
                      index,
                      duration: _animationDuration,
                      curve: _animationCurve,
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOutCubic,
                    margin: const EdgeInsets.only(right: 12),
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? _primaryGreen : _borderColor,
                        width: isSelected ? 2.4 : 1.2,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: _primaryGreen.withOpacity(0.25),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : const [
                              BoxShadow(
                                color: Color(0x06000000),
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Opacity(
                        opacity: isSelected ? 1.0 : 0.65,
                        child: Image.asset(images[index], fit: BoxFit.cover),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
        child: Row(
          children: [
            // Miqdor (- 1 +)
            Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: _surfaceGray,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _borderColor, width: 1.1),
              ),
              child: Row(
                children: [
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    onPressed: _quantity > 1
                        ? () {
                            setState(() {
                              _quantity--;
                            });
                          }
                        : null,
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: _quantity > 1
                            ? _primaryGreen
                            : const Color(0xFFD0D5DD),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.remove_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 34,
                    child: Text(
                      '$_quantity',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: _darkText,
                      ),
                    ),
                  ),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    onPressed: () {
                      setState(() {
                        _quantity++;
                      });
                    },
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: const BoxDecoration(
                        color: _primaryGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),

            // Savatga o'tish tugmasi (StadiumDetailScreen gradient uslubida)
            Expanded(
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  final mainImage = widget.images.isNotEmpty
                      ? widget.images.first
                      : 'assets/images/banner1.jpg';
                  final selectedSize = widget.sizes.isNotEmpty
                      ? widget.sizes[_selectedSizeIndex]
                      : 'Standart';

                  CartManager.instance.addItem(
                    title: widget.title,
                    image: mainImage,
                    size: selectedSize,
                    priceText: widget.price,
                    quantity: _quantity,
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartScreen(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 13.5,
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
                        "Savatga o'tish",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -0.1,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 18,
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
