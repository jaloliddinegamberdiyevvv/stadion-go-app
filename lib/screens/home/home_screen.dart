import 'dart:async';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:stadion_go_app/screens/notification_screen.dart';
import 'package:stadion_go_app/screens/stadium_detail/stadium_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController _pageController;

  Timer? _autoSlideTimer;

  int _currentBannerIndex = 0;
  bool _isUserScrolling = false;
  bool _isLocationEnabled = false;

  final List<String> _banners = const [
    'assets/images/banner_intro.png',
    'assets/images/banner_stadiums.png',
    'assets/images/banner_features.png',
  ];

  static const Duration _autoSlideDuration = Duration(seconds: 4);
  static const Duration _animationDuration = Duration(milliseconds: 650);

  static const Curve _animationCurve = Curves.easeInOutCubic;

  @override
  void initState() {
    super.initState();

    _pageController = PageController(viewportFraction: 1.0);

    _startAutoSlide();
  }

  // ======================================================
  // AUTO SLIDE
  // ======================================================

  void _startAutoSlide() {
    _autoSlideTimer?.cancel();

    _autoSlideTimer = Timer.periodic(_autoSlideDuration, (_) {
      if (!mounted || !_pageController.hasClients || _isUserScrolling) {
        return;
      }

      final nextIndex = (_currentBannerIndex + 1) % _banners.length;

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

  // ======================================================
  // USER SCROLL HANDLING
  // ======================================================

  bool _onScrollNotification(ScrollNotification notification) {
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
  }

  // ======================================================
  // DISPOSE
  // ======================================================

  @override
  void dispose() {
    _stopAutoSlide();
    _pageController.dispose();

    super.dispose();
  }

  // ======================================================
  // UI
  // ======================================================

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          // ======================================================
          // HEADER
          // ======================================================
          Row(
            children: [
              SizedBox(
                width: 150,
                height: 55,
                child: Image.asset(
                  'assets/images/header.png',
                  fit: BoxFit.contain,
                ),
              ),

              const Spacer(),

              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NotificationScreen(),
                    ),
                  );
                },
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: Color(0xFFF6F8FB),
                    ),
                    child: Center(
                      child: FaIcon(
                        FontAwesomeIcons.bell,
                        size: 20,
                        color: Color(0xFF212121),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // ======================================================
          // PREMIUM BANNER CAROUSEL
          // ======================================================
          SizedBox(
            height: 180,
            width: double.maxFinite,
            child: NotificationListener<ScrollNotification>(
              onNotification: _onScrollNotification,

              child: PageView.builder(
                controller: _pageController,
                itemCount: _banners.length,

                physics: const BouncingScrollPhysics(),

                onPageChanged: (index) {
                  setState(() {
                    _currentBannerIndex = index;
                  });
                },

                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),

                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),

                      child: Image.asset(
                        _banners[index],
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ======================================================
          // ANIMATED INDICATORS
          // ======================================================
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_banners.length, (index) {
              final isActive = _currentBannerIndex == index;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeInOutCubic,

                margin: const EdgeInsets.symmetric(horizontal: 4),

                width: isActive ? 10 : 8,
                height: isActive ? 10 : 8,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,

                  color: isActive
                      ? const Color(0xFF00B52A)
                      : const Color(0xFFB0BAC9),
                ),
              );
            }),
          ),

          const SizedBox(height: 12),

          // ======================================================
          // SEARCH FIELD
          // ======================================================
          SizedBox(
            height: 48,
            child: TextField(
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
                hintText: 'Stadion nomi yoki manzil...',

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
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFD9F2E1),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF8BD5A0), width: 1),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  _isLocationEnabled
                      ? Icons.check_circle_rounded
                      : Icons.location_on_rounded,
                  color: const Color(0xFF009B27),
                  size: 24,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    _isLocationEnabled
                        ? "Joylashuv yoqildi. Endi sizga eng yaqin stadionlarni ko'rishingiz mumkin."
                        : "Eng yaqin va sara maydonlarni ko'rish uchun manzilingizni ulashing.",
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF344054),
                      height: 1.3,
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                CupertinoButton(
                  padding: EdgeInsets.zero,
                  minSize: 0,
                  onPressed: () {
                    setState(() {
                      _isLocationEnabled = true;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF009B27),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_isLocationEnabled) ...[
                          const Icon(
                            Icons.check_rounded,
                            size: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                        ],
                        Text(
                          _isLocationEnabled ? 'Yoqildi' : 'Joylashuvni yoqish',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            letterSpacing: -0.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ======================================================
          // STADION KARTALARI (STADIUM CARDS)
          // ======================================================
          _buildStadiumCard(
            image: 'assets/images/banner1.jpg',
            title: '109-maktab',
            address: "Lolazor 5-tor ko'chasi, 19",
            distance: 'Sizdan 1.8 km',
            price: "110 000 so'm/soat",
            format: '7x7',
            type: 'Ochiq',
            surface: "Sun'iy",
            phoneNumber: '+998 91 345 67 89',
            description:
                "109-maktab maydoni, qulay kiyinish xonalari va kechki yoritgichlari bilan ta'minlangan.",
          ),

          const SizedBox(height: 14),

          _buildStadiumCard(
            image: 'assets/images/location_bc.jpg',
            title: '11ga11 stadion katta',
            address: "Husnobod ko'chasi",
            distance: 'Sizdan 3.4 km',
            price: "810 000 so'm/soat",
            format: '11x11',
            type: 'Yopiq',
            surface: 'Tabiiy',
            phoneNumber: '+998 90 123 45 67',
            description:
                'Katta professional 11ga11 tabiiy maydon, barcha qulayliklar va oliy darajadagi sharoitlar bilan ta\'minlangan.',
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // ======================================================
  // STADION KARTASI WIDGETI
  // ======================================================
  Widget _buildStadiumCard({
    required String image,
    required String title,
    required String address,
    required String distance,
    required String price,
    String format = '11x11',
    String type = 'Yopiq',
    String surface = "Sun'iy",
    String phoneNumber = '+998 90 123 45 67',
    String description =
        'Zamonaviy stadion, yuqori darajadagi sharoitlar va qulay narxlarda ijara.',
  }) {
    const Color darkText = Color(0xFF101D30);
    const Color primaryGreen = Color(0xFF00B52A);

    return Container(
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
            color: darkText.withOpacity(0.055),
            blurRadius: 20,
            spreadRadius: -1,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: darkText.withOpacity(0.025),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => StadiumDetailScreen(
                  title: title,
                  address: address,
                  price: price,
                  distance: distance,
                  format: format,
                  type: type,
                  surface: surface,
                  phoneNumber: phoneNumber,
                  description: description,
                  images: [
                    image,
                    'assets/images/banner1.jpg',
                    'assets/images/location_bc.jpg',
                  ],
                ),
              ),
            );
          },
          splashColor: primaryGreen.withOpacity(0.06),
          highlightColor: primaryGreen.withOpacity(0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stadion rasmi + format nishoni + yumshoq pastki gradient
              SizedBox(
                width: double.infinity,
                height: 172,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(image, fit: BoxFit.cover),

                    // Pastki yumshoq o'tish gradienti
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      height: 54,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.32),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Format va tur nishoni
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: darkText.withOpacity(0.72),
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.18),
                            width: 0.9,
                          ),
                        ),
                        child: Text(
                          '$format • $type',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.1,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Stadion ma'lumotlari
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nomi
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w700,
                        color: darkText,
                        letterSpacing: -0.25,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Manzili
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: Color(0xFF667085),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            address,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF667085),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    // Joylashuv yoqilganda chiqadigan masofa
                    if (_isLocationEnabled) ...[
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
                            distance,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF0E8A25),
                            ),
                          ),
                        ],
                      ),
                    ],

                    const SizedBox(height: 11),

                    // Narx kapsulasi va batafsil ko'rsatkich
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
                                primaryGreen.withOpacity(0.12),
                                primaryGreen.withOpacity(0.06),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(
                              color: primaryGreen.withOpacity(0.22),
                              width: 0.9,
                            ),
                          ),
                          child: Text(
                            price,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: primaryGreen,
                              letterSpacing: -0.2,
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
      ),
    );
  }
}
