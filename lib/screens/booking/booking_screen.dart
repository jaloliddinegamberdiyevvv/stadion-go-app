import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stadion_go_app/screens/order/order_created_screen.dart';
import 'package:stadion_go_app/screens/order/order_model.dart';

class BookingScreen extends StatefulWidget {
  final String stadiumTitle;
  final String stadiumAddress;
  final String stadiumImage;
  final String pricePerHour;

  const BookingScreen({
    super.key,
    this.stadiumTitle = 'Bunyodkor Stadium',
    this.stadiumAddress = 'Tashkent, Yunusobod',
    this.stadiumImage = 'assets/images/banner1.jpg',
    this.pricePerHour = "110 000 so'm/soat",
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  late DateTime _selectedDate;
  late List<DateTime> _dates;

  final List<String> _timeSlots = const [
    '16:00 - 17:00',
    '17:00 - 18:00',
    '18:00 - 19:00',
    '19:00 - 20:00',
    '20:00 - 21:00',
    '21:00 - 22:00',
    '22:00 - 23:00',
    '23:00 - 24:00',
  ];

  String _selectedTimeSlot = '18:00 - 19:00';

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedDate = DateTime(now.year, now.month, now.day);

    // Bugundan boshlab 5 kunlik sanalar ro'yxati
    _dates = List.generate(
      5,
      (index) => DateTime(now.year, now.month, now.day + index),
    );
  }

  // Hafta kunlari qisqartmasi
  String _getWeekdayShort(int weekday) {
    switch (weekday) {
      case 1:
        return 'Dush';
      case 2:
        return 'Sesh';
      case 3:
        return 'Chor';
      case 4:
        return 'Pay';
      case 5:
        return 'Jum';
      case 6:
        return 'Shan';
      case 7:
        return 'Yak';
      default:
        return '';
    }
  }

  // Hafta kunlari to'liq
  String _getWeekdayFull(int weekday) {
    switch (weekday) {
      case 1:
        return 'Dushanba';
      case 2:
        return 'Seshanba';
      case 3:
        return 'Chorshanba';
      case 4:
        return 'Payshanba';
      case 5:
        return 'Juma';
      case 6:
        return 'Shanba';
      case 7:
        return 'Yakshanba';
      default:
        return '';
    }
  }

  // Oy nomi
  String _getMonthName(int month, {bool short = false}) {
    const shortMonths = [
      'yan',
      'fev',
      'mar',
      'apr',
      'may',
      'iyn',
      'iyl',
      'avg',
      'sen',
      'okt',
      'noy',
      'dek',
    ];
    const fullMonths = [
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
    if (month >= 1 && month <= 12) {
      return short ? shortMonths[month - 1] : fullMonths[month - 1];
    }
    return '';
  }

  // Narxni hisoblash
  int _parsePrice() {
    final clean = widget.pricePerHour.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(clean) ?? 110000;
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]} ',
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = _parsePrice();
    const depositPrice = 20000;
    final stadiumPayPrice = totalPrice > depositPrice
        ? totalPrice - depositPrice
        : 0;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          minSize: 0,
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xFF212121),
            size: 18,
          ),
        ),
        title: Text(
          'Band qilish',
          style: GoogleFonts.urbanist(
            fontSize: 20,
            color: Color(0xFF212121),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              // physics: const BouncingScrollPhysics(),
              children: [
                const SizedBox(height: 8),

                // ======================================================
                // STADION MINI KARTASI
                // ======================================================
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F8FB),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFFE8EDF3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: SizedBox(
                          width: 82,
                          height: 64,
                          child: Image.asset(
                            widget.stadiumImage,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.stadiumTitle,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF101D30),
                                letterSpacing: -0.2,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.stadiumAddress,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF667085),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ======================================================
                // SANA SARLAVHASI VA TANLOVCHI
                // ======================================================
                const Text(
                  'Sana',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF101D30),
                  ),
                ),
                const SizedBox(height: 10),

                // Tanlangan sana ko'rsatuvchi kapsula
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F8FB),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFE8EDF3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_month_rounded,
                        color: Color(0xFF101D30),
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${_selectedDate.day}-${_getMonthName(_selectedDate.month, short: true)}, ${_getWeekdayShort(_selectedDate.weekday)}',
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF101D30),
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: Color(0xFF667085),
                        size: 22,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // 5 kunlik sanalar tugmalari
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: _dates.map((date) {
                    final isSelected =
                        date.year == _selectedDate.year &&
                        date.month == _selectedDate.month &&
                        date.day == _selectedDate.day;

                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDate = date;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          padding: const EdgeInsets.symmetric(vertical: 12),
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
                                      color: const Color(
                                        0xFF00B52A,
                                      ).withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ]
                                : null,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${date.day}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: isSelected
                                      ? Colors.white
                                      : const Color(0xFF101D30),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _getWeekdayShort(date.weekday),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: isSelected
                                      ? Colors.white.withOpacity(0.9)
                                      : const Color(0xFF667085),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 22),

                // ======================================================
                // VAQTNI TANLASH (17:00-18:00, 18:00-19:00 va h.k.)
                // ======================================================
                const Text(
                  'Vaqtni tanlang',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF101D30),
                  ),
                ),
                const SizedBox(height: 12),

                // 17:00 dan 24:00 gacha bo'lgan oraliqlar (2 ustunli Grid)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _timeSlots.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 3.2,
                  ),
                  itemBuilder: (context, index) {
                    final slot = _timeSlots[index];
                    final isSelected = _selectedTimeSlot == slot;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedTimeSlot = slot;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF00B52A)
                              : const Color(0xFFF6F8FB),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF00B52A)
                                : const Color(0xFFE8EDF3),
                            width: 1.2,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF00B52A,
                                    ).withOpacity(0.25),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ]
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            slot,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF344054),
                              letterSpacing: -0.1,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                // ======================================================
                // BRON MA'LUMOTLARI KARTASI
                // ======================================================
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFE8EDF3),
                      width: 1,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x06000000),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Bron ma'lumotlari",
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF101D30),
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Stadion nomi
                      _buildSummaryRow(
                        icon: Icons.sports_soccer_rounded,
                        label: widget.stadiumTitle,
                        isBold: true,
                      ),
                      const SizedBox(height: 10),

                      // Sana
                      _buildSummaryRow(
                        icon: Icons.calendar_today_rounded,
                        label:
                            '${_selectedDate.day}-${_getMonthName(_selectedDate.month)}, ${_getWeekdayFull(_selectedDate.weekday)}',
                      ),
                      const SizedBox(height: 10),

                      // Vaqt oralig'i
                      _buildSummaryRow(
                        icon: Icons.access_time_rounded,
                        label: _selectedTimeSlot,
                      ),
                      const SizedBox(height: 12),

                      // Jami narx
                      Row(
                        children: [
                          const Icon(
                            Icons.payments_outlined,
                            size: 19,
                            color: Color(0xFF0E8A25),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "${_formatNumber(totalPrice)} so'm",
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0E8A25),
                              letterSpacing: -0.2,
                            ),
                          ),
                        ],
                      ),

                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Divider(
                          color: Color(0xFFEAECF0),
                          thickness: 1,
                          height: 1,
                        ),
                      ),

                      // Oldindan to'lov
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFF00B52A),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF475467),
                              ),
                              children: [
                                const TextSpan(text: "Oldindan to'lov: "),
                                TextSpan(
                                  text: "${_formatNumber(depositPrice)} so'm",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF101D30),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Stadionda to'lov
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFF00B52A),
                                width: 2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF475467),
                              ),
                              children: [
                                const TextSpan(text: "Stadionda to'lov: "),
                                TextSpan(
                                  text:
                                      "${_formatNumber(stadiumPayPrice)} so'm",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF101D30),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),

          // ======================================================
          // PASTKI "TASDIQLASH" TUGMASI (STICKY BOTTOM BAR)
          // ======================================================
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(22),
                ),
                border: Border.all(color: const Color(0xFFE8EDF3), width: 1),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0F000000),
                    blurRadius: 18,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    final formattedDate =
                        "${_selectedDate.day.toString().padLeft(2, '0')}.${_selectedDate.month.toString().padLeft(2, '0')}.${_selectedDate.year}";
                    final totalFormatted = "${_formatNumber(totalPrice)} so'm";
                    final remainingFormatted =
                        "${_formatNumber(stadiumPayPrice)} so'm";

                    final newOrder = OrderManager.instance.addOrder(
                      stadiumTitle: widget.stadiumTitle,
                      stadiumAddress: widget.stadiumAddress,
                      stadiumImage: widget.stadiumImage,
                      date: formattedDate,
                      timeSlot: _selectedTimeSlot.replaceAll(' - ', ' — '),
                      totalPrice: totalFormatted,
                      depositPrice: "${_formatNumber(depositPrice)} so'm",
                      remainingPrice: remainingFormatted,
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            OrderCreatedScreen(order: newOrder),
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 52,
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
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Tasdiqlash',
                          style: TextStyle(
                            fontSize: 16,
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
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow({
    required IconData icon,
    required String label,
    bool isBold = false,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF667085)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.w500,
              color: isBold ? const Color(0xFF101D30) : const Color(0xFF475467),
            ),
          ),
        ),
      ],
    );
  }
}
