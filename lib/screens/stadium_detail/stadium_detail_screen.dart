import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:stadion_go_app/screens/booking/booking_screen.dart';

class StadiumDetailScreen extends StatefulWidget {
  final String title;
  final String address;
  final String price;
  final String distance;
  final List<String> images;
  final String format; // 11x11, 7x7 va h.k.
  final String type; // Yopiq yoki Ochiq
  final String surface; // Sun'iy yoki Tabiiy
  final String phoneNumber;
  final String description;

  const StadiumDetailScreen({
    super.key,
    required this.title,
    required this.address,
    required this.price,
    this.distance = '',
    this.images = const [
      'assets/images/banner1.jpg',
      'assets/images/location_bc.jpg',
      'assets/images/banner1.jpg',
    ],
    this.format = '11x11',
    this.type = 'Yopiq',
    this.surface = "Sun'iy",
    this.phoneNumber = '+998 90 123 45 67',
    this.description =
        'Zamonaviy stadion, yuqori darajadagi sharoitlar va qulay narxlarda ijara.',
  });

  @override
  State<StadiumDetailScreen> createState() => _StadiumDetailScreenState();
}

class _StadiumDetailScreenState extends State<StadiumDetailScreen> {
  static const Color _primaryGreen = Color(0xFF00B52A);
  static const Color _darkText = Color(0xFF101D30);
  static const Color _mutedText = Color(0xFF667085);
  static const Color _borderColor = Color(0xFFE4EBF2);

  late final PageController _pageController;
  Timer? _autoSlideTimer;

  int _selectedImageIndex = 0;
  bool _isUserScrolling = false;
  bool _isFavorite = false;

  static const Duration _autoSlideDuration = Duration(seconds: 4);
  static const Duration _animationDuration = Duration(milliseconds: 600);
  static const Curve _animationCurve = Curves.easeInOutCubic;

  @override
  void initState() {
    super.initState();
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
          // ======================================================
          // ASOSIY RO'YXAT (SAFEAREA + LISTVIEW)
          // ======================================================
          SafeArea(
            top: false,
            bottom: false,
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // 1. RASM VA PREVIEW SLAYDER
                _buildImageHeader(imagesList),

                // 2. STADION ASOSIY MA'LUMOTLARI
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      // Stadion nomi
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 22.5,
                          fontWeight: FontWeight.w800,
                          color: _darkText,
                          letterSpacing: -0.45,
                        ),
                      ),

                      if (widget.distance.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(
                              Icons.near_me_rounded,
                              size: 15,
                              color: Color(0xFF0E8A25),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              widget.distance,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0E8A25),
                              ),
                            ),
                          ],
                        ),
                      ],

                      const SizedBox(height: 14),

                      // Xususiyatlar (Badges: 11x11, Yopiq/Ochiq, Sun'iy/Tabiiy)
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          _buildFeatureBadge(
                            icon: Icons.sports_soccer_rounded,
                            label: widget.format,
                          ),
                          _buildFeatureBadge(
                            icon: Icons.roofing_rounded,
                            label: widget.type,
                          ),
                          _buildFeatureBadge(
                            icon: Icons.grass_rounded,
                            label: widget.surface,
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      // Telefon raqam bloki
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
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
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFDF3),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFFABEFC6),
                                  width: 1,
                                ),
                              ),
                              child: const Icon(
                                Icons.phone_rounded,
                                color: Color(0xFF0E8A25),
                                size: 19,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Bog'lanish uchun",
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w500,
                                      color: _mutedText,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    widget.phoneNumber,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: _darkText,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Tavsif sarlavhasi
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

                      // Tavsif matni
                      Text(
                        widget.description,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: _mutedText,
                          height: 1.55,
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Manzil bloki
                      const Text(
                        'Manzil',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: _darkText,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: _borderColor, width: 1.1),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFDF3),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.location_on_rounded,
                                color: Color(0xFF0E8A25),
                                size: 19,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(
                                  widget.address,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF344054),
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Pastki bar ostida yopilib qolmasligi uchun bo'sh joy
                      const SizedBox(height: 116),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ======================================================
          // PASTKI "BAND QILISH" TUGMASI (STICKY BOTTOM BAR)
          // ======================================================
          Positioned(left: 0, right: 0, bottom: 0, child: _buildBottomBar()),
        ],
      ),
    );
  }

  // ======================================================
  // RASM SLAYDERI VA PASTIDAGI PREVIEW THUMBNAILLAR
  // ======================================================
  Widget _buildImageHeader(List<String> images) {
    final screenHeight = MediaQuery.of(context).size.height;
    final topPadding = MediaQuery.of(context).padding.top;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Asosiy katta rasm (To'liq kenglikda, Edge-to-Edge)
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
                    }
                    if (notification is ScrollEndNotification) {
                      _isUserScrolling = false;
                      _startAutoSlide();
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
                      );
                    },
                  ),
                ),
              ),
            ),

            // Yuqori qoramtir gradient (Status bar va tugmalar tiniq ko'rinishi uchun)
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
                      Colors.black.withOpacity(0.55),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Yuqori amallar: Orqaga qaytish va Yurakcha
            Positioned(
              top: topPadding + 8,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Orqaga qaytish tugmasi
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

                  // Sevimlilar (Yurakcha) tugmasi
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

        // 2. Asosiy rasmning TAGIDA turuvchi kichik rasmlar (Thumbnails)
        if (images.length > 1)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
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
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isSelected ? _primaryGreen : _borderColor,
                        width: isSelected ? 2.5 : 1.2,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: _primaryGreen.withOpacity(0.28),
                                blurRadius: 10,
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
                      borderRadius: BorderRadius.circular(16),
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

  // ======================================================
  // XUSUSIYAT NISHONI (FEATURE BADGE)
  // ======================================================
  Widget _buildFeatureBadge({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8.5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _borderColor, width: 1.1),
        boxShadow: [
          BoxShadow(
            color: _darkText.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: _primaryGreen),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF344054),
              letterSpacing: -0.1,
            ),
          ),
        ],
      ),
    );
  }

  // ======================================================
  // BOTTOM BAR (NARX VA BAND QILISH)
  // ======================================================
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Narxi
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.price,
                  style: const TextStyle(
                    fontSize: 17.5,
                    fontWeight: FontWeight.w800,
                    color: _darkText,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),

            // Band qilish tugmasi
            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookingScreen(
                      stadiumTitle: widget.title,
                      stadiumAddress: widget.address,
                      stadiumImage: widget.images.isNotEmpty
                          ? widget.images.first
                          : 'assets/images/banner1.jpg',
                      pricePerHour: widget.price,
                    ),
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
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Band qilish',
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
          ],
        ),
      ),
    );
  }
}
