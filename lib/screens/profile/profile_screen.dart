import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color _primaryGreen = Color(0xFF00B52A);
  static const Color _lightGreen = Color(0xFF00C830);
  static const Color _darkGreen = Color(0xFF0E8A25);
  static const Color _darkText = Color(0xFF101D30);
  static const Color _mutedText = Color(0xFF667085);
  static const Color _surfaceGray = Color(0xFFF6F8FB);
  static const Color _borderColor = Color(0xFFE4EBF2);
  static const Color _dangerRed = Color(0xFFD92D20);
  static const Color _dangerBg = Color(0xFFFEF3F2);

  String _fullName = '';
  final String _phoneNumber = '+998 (93) 414-78-87';
  String _selectedLanguage = 'uz';
  bool _isDarkTheme = false;
  bool _notificationsEnabled = true;

  void _showSnack(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        backgroundColor: isError ? _dangerRed : _primaryGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _editFullName() async {
    final controller = TextEditingController(text: _fullName);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: const Text(
          "To'liq ismni kiriting",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _darkText,
          ),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          cursorColor: _primaryGreen,
          decoration: InputDecoration(
            hintText: 'Masalan: Sardorbek Alimov',
            hintStyle: const TextStyle(color: Color(0xFF98A2B3), fontSize: 14),
            filled: true,
            fillColor: _surfaceGray,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 13,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: _borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: _borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: _primaryGreen, width: 1.5),
            ),
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Bekor qilish',
              style: TextStyle(color: _mutedText, fontWeight: FontWeight.w600),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryGreen,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            ),
            child: const Text(
              'Saqlash',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (result != null) {
      setState(() {
        _fullName = result;
      });
      _showSnack("Ma'lumotlar saqlandi");
    }
  }

  void _copyLink(String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    HapticFeedback.lightImpact();
    _showSnack('$label nusxalandi: $value');
  }

  void _showLegalSheet(String title, String body) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD0D5DD),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: _darkText,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                body,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.55,
                  color: _mutedText,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => Navigator.pop(ctx),
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_lightGreen, _primaryGreen],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(
                      child: Text(
                        'Tushunarli',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDangerAction({
    required String title,
    required String description,
    required String confirmText,
    required VoidCallback onConfirm,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _darkText,
          ),
        ),
        content: Text(
          description,
          style: const TextStyle(fontSize: 14, height: 1.45, color: _mutedText),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(
              'Bekor qilish',
              style: TextStyle(color: _mutedText, fontWeight: FontWeight.w600),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: _dangerRed,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            ),
            child: Text(
              confirmText,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      onConfirm();
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFD),
      body: SingleChildScrollView(
        // physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 0),
        child: Column(
          children: [
            // ==========================================================
            // 1. YASHIL GRADIENT HEADER VA AVATAR
            // ==========================================================
            _buildHeader(topPadding),

            const SizedBox(height: 12),

            // Telefon raqami va tezkor tahrirlash
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                _fullName.isNotEmpty ? _fullName : _phoneNumber,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: _darkText,
                  letterSpacing: -0.3,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ======================================================
                  // 2. SHAXSIY MA'LUMOTLAR KARTASI
                  // ======================================================
                  _buildCard(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            _buildIconBox(
                              icon: Icons.person_outline_rounded,
                              iconColor: _darkGreen,
                              bgColor: const Color(0xFFECFDF3),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "To'liq ism",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: _mutedText,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _fullName.isEmpty ? '-' : _fullName,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: _darkText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            CupertinoButton(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              onPressed: _editFullName,
                              child: Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFECFDF3),
                                  borderRadius: BorderRadius.circular(11),
                                  border: Border.all(
                                    color: const Color(0xFFABEFC6),
                                    width: 0.9,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.edit_rounded,
                                  size: 18,
                                  color: _darkGreen,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      _buildDivider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            _buildIconBox(
                              icon: Icons.phone_outlined,
                              iconColor: _darkGreen,
                              bgColor: const Color(0xFFECFDF3),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Telefon raqam',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: _mutedText,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _phoneNumber,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: _darkText,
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

                  const SizedBox(height: 22),

                  // ======================================================
                  // 3. TILNI TANLANG
                  // ======================================================
                  _buildSectionHeader(
                    icon: Icons.language_rounded,
                    title: 'Tilni tanlang',
                  ),
                  const SizedBox(height: 10),
                  _buildCard(
                    children: [
                      _buildRadioTile(
                        leading: _buildUzbekFlag(),
                        title: "O'zbekcha",
                        isSelected: _selectedLanguage == 'uz',
                        onTap: () {
                          setState(() => _selectedLanguage = 'uz');
                          _showSnack("Til O'zbekchaga o'zgartirildi");
                        },
                      ),
                      _buildDivider(),
                      _buildRadioTile(
                        leading: _buildRussianFlag(),
                        title: 'Русский',
                        isSelected: _selectedLanguage == 'ru',
                        onTap: () {
                          setState(() => _selectedLanguage = 'ru');
                          _showSnack('Язык изменён на Русский');
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // ======================================================
                  // 4. MAVZU
                  // ======================================================
                  _buildSectionHeader(
                    icon: Icons.palette_outlined,
                    title: 'Mavzu',
                  ),
                  const SizedBox(height: 10),
                  _buildCard(
                    children: [
                      _buildRadioTile(
                        leading: _buildIconBox(
                          icon: Icons.wb_sunny_outlined,
                          iconColor: _darkGreen,
                          bgColor: const Color(0xFFECFDF3),
                        ),
                        title: "Yorug'",
                        isSelected: !_isDarkTheme,
                        onTap: () => setState(() => _isDarkTheme = false),
                      ),
                      _buildDivider(),
                      _buildRadioTile(
                        leading: _buildIconBox(
                          icon: Icons.nightlight_round_outlined,
                          iconColor: _darkText,
                          bgColor: _surfaceGray,
                        ),
                        title: "Qorong'u",
                        isSelected: _isDarkTheme,
                        onTap: () {
                          setState(() => _isDarkTheme = true);
                          _showSnack("Qorong'u mavzu tez kunda qo'shiladi");
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // ======================================================
                  // 5. BILDIRISHNOMALAR
                  // ======================================================
                  _buildSectionHeader(
                    icon: Icons.notifications_none_rounded,
                    title: 'Bildirishnomalar',
                  ),
                  const SizedBox(height: 10),
                  _buildCard(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            _buildIconBox(
                              icon: Icons.notifications_active_outlined,
                              iconColor: _darkGreen,
                              bgColor: const Color(0xFFECFDF3),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _notificationsEnabled
                                    ? 'Bildirishnomalar yoqilgan'
                                    : "Bildirishnomalar o'chirilgan",
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _darkText,
                                ),
                              ),
                            ),
                            CupertinoSwitch(
                              value: _notificationsEnabled,
                              activeTrackColor: _primaryGreen,
                              onChanged: (value) {
                                setState(() => _notificationsEnabled = value);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // ======================================================
                  // 6. ALOQA VA IJTIMOIY TARMOQLAR
                  // ======================================================
                  _buildSectionHeader(
                    icon: Icons.alternate_email_rounded,
                    title: 'Aloqa va ijtimoiy tarmoqlar',
                  ),
                  const SizedBox(height: 10),
                  _buildCard(
                    children: [
                      _buildActionTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDF2F8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: FaIcon(
                              FontAwesomeIcons.instagram,
                              size: 19,
                              color: Color(0xFFE1306C),
                            ),
                          ),
                        ),
                        title: 'Instagram',
                        subtitle: '@stadiongo.uz',
                        onTap: () => _copyLink('Instagram', '@stadiongo.uz'),
                      ),
                      _buildDivider(),
                      _buildActionTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.public_rounded,
                            size: 20,
                            color: _primaryGreen,
                          ),
                        ),
                        title: 'Veb-sayt',
                        subtitle: 'stadiongo.uz',
                        onTap: () =>
                            _copyLink('Veb-sayt', 'https://stadiongo.uz'),
                      ),
                      _buildDivider(),
                      _buildActionTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF8FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: FaIcon(
                              FontAwesomeIcons.telegram,
                              size: 19,
                              color: Color(0xFF2AABEE),
                            ),
                          ),
                        ),
                        title: 'Telegram bot',
                        subtitle: '@stadiongo_bot',
                        onTap: () =>
                            _copyLink('Telegram bot', '@stadiongo_bot'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // ======================================================
                  // 7. FOYDALANISH SHARTLARI
                  // ======================================================
                  _buildSectionHeader(
                    icon: Icons.description_outlined,
                    title: 'Foydalanish shartlari',
                  ),
                  const SizedBox(height: 10),
                  _buildCard(
                    children: [
                      _buildActionTile(
                        leading: _buildIconBox(
                          icon: Icons.article_outlined,
                          iconColor: _darkGreen,
                          bgColor: const Color(0xFFECFDF3),
                        ),
                        title: 'Foydalanish shartlari',
                        onTap: () => _showLegalSheet(
                          'Foydalanish shartlari',
                          "StadionGo ilovasi orqali stadionlarni band qilish va sport mahsulotlariga buyurtma berishda taqdim etilgan ma'lumotlarning to'g'riligi foydalanuvchi zimmasida. Oldindan to'lovlar belgilangan tartibda amalga oshiriladi.",
                        ),
                      ),
                      _buildDivider(),
                      _buildActionTile(
                        leading: _buildIconBox(
                          icon: Icons.verified_user_outlined,
                          iconColor: _darkGreen,
                          bgColor: const Color(0xFFECFDF3),
                        ),
                        title: 'Maxfiylik siyosati',
                        onTap: () => _showLegalSheet(
                          'Maxfiylik siyosati',
                          "Sizning shaxsiy ma'lumotlaringiz (ismingiz, telefon raqamingiz va buyurtmalar tarixi) xavfsiz saqlanadi hamda uchinchi shaxslarga ruxsatsiz uzatilmaydi.",
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // ======================================================
                  // 8. XAVFLI BO'LIM
                  // ======================================================
                  _buildSectionHeader(
                    icon: Icons.shield_outlined,
                    title: "Xavfli bo'lim",
                    iconColor: _dangerRed,
                    iconBgColor: _dangerBg,
                  ),
                  const SizedBox(height: 10),
                  _buildCard(
                    children: [
                      _buildActionTile(
                        leading: _buildIconBox(
                          icon: Icons.power_settings_new_rounded,
                          iconColor: _dangerRed,
                          bgColor: _dangerBg,
                        ),
                        title: 'Chiqish',
                        onTap: () => _confirmDangerAction(
                          title: 'Akkauntdan chiqish',
                          description:
                              "Haqiqatan ham akkauntingizdan chiqmoqchimisiz?",
                          confirmText: 'Chiqish',
                          onConfirm: () => _showSnack('Akkauntdan chiqildi'),
                        ),
                      ),
                      _buildDivider(),
                      _buildActionTile(
                        leading: _buildIconBox(
                          icon: Icons.person_remove_outlined,
                          iconColor: _dangerRed,
                          bgColor: _dangerBg,
                        ),
                        title: "Akkauntni o'chirish",
                        titleColor: _dangerRed,
                        chevronColor: _dangerRed.withOpacity(0.6),
                        onTap: () => _confirmDangerAction(
                          title: "Akkauntni o'chirish",
                          description:
                              "Bu amalni ortga qaytarib bo'lmaydi. Barcha buyurtma va ma'lumotlaringiz o'chiriladi.",
                          confirmText: "O'chirish",
                          onConfirm: () => _showSnack(
                            "Akkauntni o'chirish so'rovi yuborildi",
                            isError: true,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // const SizedBox(height: 24),

                  // ======================================================
                  // 9. FOOTER VERSIYA
                  // ======================================================
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: const Center(
                      child: Text(
                        'Stadion Go v1.0',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF98A2B3),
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
    );
  }

  Widget _buildHeader(double topPadding) {
    final headerHeight = topPadding + 132;
    return SizedBox(
      height: headerHeight + 48,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Container(
            height: headerHeight,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [_lightGreen, _primaryGreen, _darkGreen],
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(34)),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(34),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -28,
                    right: -24,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.10),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -36,
                    left: -18,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.08),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Avatar
          Positioned(
            top: headerHeight - 54,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 108,
                  height: 108,
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF3),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: _darkText.withOpacity(0.12),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    size: 52,
                    color: _primaryGreen,
                  ),
                ),
                // Positioned(
                //   right: 2,
                //   bottom: 2,
                //   child: CupertinoButton(
                //     padding: EdgeInsets.zero,
                //     minimumSize: Size.zero,
                //     onPressed: () {
                //       _showSnack("Profil rasmini yuklash tez kunda qo'shiladi");
                //     },
                //     child: Container(
                //       width: 34,
                //       height: 34,
                //       decoration: BoxDecoration(
                //         gradient: const LinearGradient(
                //           colors: [_lightGreen, _primaryGreen],
                //         ),
                //         shape: BoxShape.circle,
                //         border: Border.all(color: Colors.white, width: 2.5),
                //         boxShadow: [
                //           BoxShadow(
                //             color: _primaryGreen.withOpacity(0.30),
                //             blurRadius: 8,
                //             offset: const Offset(0, 3),
                //           ),
                //         ],
                //       ),
                //       child: const Icon(
                //         Icons.camera_alt_rounded,
                //         size: 16,
                //         color: Colors.white,
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    Color iconColor = _darkGreen,
    Color iconBgColor = const Color(0xFFECFDF3),
  }) {
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: iconBgColor,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(icon, size: 17, color: iconColor),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w700,
            color: _darkText,
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _borderColor, width: 1.1),
        boxShadow: [
          BoxShadow(
            color: _darkText.withOpacity(0.045),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 14),
      child: Divider(color: Color(0xFFEAECF0), height: 1, thickness: 1),
    );
  }

  Widget _buildIconBox({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 20, color: iconColor),
    );
  }

  Widget _buildRadioTile({
    required Widget leading,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: _darkText,
                  ),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? _primaryGreen : Colors.transparent,
                  border: Border.all(
                    color: isSelected ? _primaryGreen : const Color(0xFFD0D5DD),
                    width: 1.8,
                  ),
                ),
                child: isSelected
                    ? const Icon(
                        Icons.check_rounded,
                        size: 15,
                        color: Colors.white,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionTile({
    required Widget leading,
    required String title,
    String? subtitle,
    Color titleColor = _darkText,
    Color chevronColor = const Color(0xFF98A2B3),
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: titleColor,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: _mutedText,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, size: 22, color: chevronColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUzbekFlag() {
    return Container(
      width: 30,
      height: 20,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.black.withOpacity(0.08), width: 0.6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 4,
            offset: const Offset(0, 1.5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4.4),
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(child: Container(color: const Color(0xFF0099B5))),
                Container(height: 1.2, color: const Color(0xFFCE1126)),
                Expanded(child: Container(color: Colors.white)),
                Container(height: 1.2, color: const Color(0xFFCE1126)),
                Expanded(child: Container(color: const Color(0xFF1EB53A))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRussianFlag() {
    return Container(
      width: 30,
      height: 20,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.black.withOpacity(0.08), width: 0.6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 4,
            offset: const Offset(0, 1.5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4.4),
        child: Column(
          children: [
            Expanded(child: Container(color: Colors.white)),
            Expanded(child: Container(color: const Color(0xFF0039A6))),
            Expanded(child: Container(color: const Color(0xFFD52B1E))),
          ],
        ),
      ),
    );
  }
}
