import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stadion_go_app/screens/order/order_model.dart';

const Color _green = Color(0xFF00B52A);
const Color _greenDeep = Color(0xFF07912A);
const Color _ink = Color(0xFF101D30);
const Color _muted = Color(0xFF667085);
const Color _line = Color(0xFFE6EBF1);
const Color _sheet = Color(0xFFF7F8FA);
const Color _danger = Color(0xFFFF4D3A);

Future<bool> showStadiumPaymentSheet(BuildContext context, OrderItem order) {
  if (!order.isPayable) return Future.value(false);
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0xFF101D30).withValues(alpha: 0.46),
    builder: (context) => _PaymentSheet(order: order),
  ).then((paid) => paid ?? false);
}

Future<bool> showStadiumCancelSheet(BuildContext context, OrderItem order) {
  if (order.status != OrderStatus.inProgress) return Future.value(false);
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0xFF101D30).withValues(alpha: 0.46),
    builder: (context) => _CancelSheet(order: order),
  ).then((cancelled) => cancelled ?? false);
}

class _SheetFrame extends StatelessWidget {
  final Widget child;

  const _SheetFrame({required this.child});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 16 + bottom),
        child: child,
      ),
    );
  }
}

class _Handle extends StatelessWidget {
  const _Handle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 42,
        height: 4,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFE4E7EC),
          borderRadius: BorderRadius.circular(99),
        ),
      ),
    );
  }
}

class _PaymentSheet extends StatefulWidget {
  final OrderItem order;

  const _PaymentSheet({required this.order});

  @override
  State<_PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<_PaymentSheet> {
  String? _method;
  bool _paying = false;
  bool _success = false;

  late final TapGestureRecognizer _termsTap;
  late final TapGestureRecognizer _privacyTap;

  @override
  void initState() {
    super.initState();
    _termsTap = TapGestureRecognizer()
      ..onTap = () => _openPolicy(
            'Foydalanish shartlari',
            "Bandlovni tasdiqlash orqali joy 10 daqiqa ushlab turiladi. Shu vaqt ichida 20 000 so'm oldindan to'lov qilinsa, qolgan summa o'yindan keyin stadionda to'lanadi.",
          );
    _privacyTap = TapGestureRecognizer()
      ..onTap = () => _openPolicy(
            'Maxfiylik siyosati',
            "To'lov Payme yoki Click orqali amalga oshadi. Karta ma'lumotlari ilovada saqlanmaydi.",
          );
  }

  @override
  void dispose() {
    _termsTap.dispose();
    _privacyTap.dispose();
    super.dispose();
  }

  void _openPolicy(String title, String body) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _ink,
          ),
        ),
        content: Text(
          body,
          style: const TextStyle(fontSize: 14, height: 1.45, color: _muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Tushunarli',
              style: TextStyle(fontWeight: FontWeight.w700, color: _greenDeep),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pay() async {
    if (_method == null || _paying || !widget.order.isPayable) return;
    HapticFeedback.mediumImpact();
    setState(() => _paying = true);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    OrderManager.instance.payOrder(widget.order.id, _method!);
    setState(() {
      _paying = false;
      _success = true;
    });
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final ready = _method != null && !_paying;

    return _SheetFrame(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        child: _success
            ? const _PaymentSuccess()
            : SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _Handle(),
                    const Text(
                      "To'lov qilish",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: _ink,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _AmountRow(label: 'Jami', value: order.totalPrice),
                    const SizedBox(height: 8),
                    _AmountRow(
                      label: "O'yindan keyin to'laysiz",
                      value: order.remainingPrice,
                    ),
                    const SizedBox(height: 8),
                    _AmountRow(
                      label: "Hozir to'laysiz",
                      value: order.depositPrice,
                      highlight: true,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Online to'lov",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: _ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Payme yoki Click orqali to'lovni avtomatik amalga oshiring",
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: _muted,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _MethodTile(
                      selected: _method == 'Payme',
                      onTap: () => setState(() => _method = 'Payme'),
                      leading: const _PaymeMark(),
                      title: 'Payme',
                    ),
                    const SizedBox(height: 10),
                    _MethodTile(
                      selected: _method == 'Click',
                      onTap: () => setState(() => _method = 'Click'),
                      leading: const _ClickMark(),
                      title: 'Click',
                    ),
                    const SizedBox(height: 16),
                    _PrimaryButton(
                      label: "To'lov qilish",
                      enabled: ready,
                      loading: _paying,
                      onPressed: _pay,
                    ),
                    const SizedBox(height: 12),
                    _TermsText(termsTap: _termsTap, privacyTap: _privacyTap),
                  ],
                ),
              ),
      ),
    );
  }
}

class _PaymentSuccess extends StatelessWidget {
  const _PaymentSuccess();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _Handle(),
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: _green.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_rounded, color: _greenDeep, size: 40),
          ),
          const SizedBox(height: 16),
          const Text(
            "To'lov qabul qilindi",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: _ink,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Buyurtma tarixga o'tkazildi",
            style: TextStyle(fontSize: 13.5, color: _muted),
          ),
        ],
      ),
    );
  }
}

class _CancelSheet extends StatefulWidget {
  final OrderItem order;

  const _CancelSheet({required this.order});

  @override
  State<_CancelSheet> createState() => _CancelSheetState();
}

class _CancelSheetState extends State<_CancelSheet> {
  late final TapGestureRecognizer _termsTap;
  late final TapGestureRecognizer _privacyTap;

  @override
  void initState() {
    super.initState();
    _termsTap = TapGestureRecognizer()
      ..onTap = () => _open('Foydalanish shartlari');
    _privacyTap = TapGestureRecognizer()
      ..onTap = () => _open('Maxfiylik siyosati');
  }

  void _open(String title) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w800, color: _ink),
        ),
        content: const Text(
          "Bekor qilingan bandlov boshqa foydalanuvchiga ochiladi. Oldindan to'lov olinmagan bo'lsa, hisobdan yechilmaydi.",
          style: TextStyle(fontSize: 14, height: 1.45, color: _muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Yopish',
              style: TextStyle(fontWeight: FontWeight.w700, color: _greenDeep),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _termsTap.dispose();
    _privacyTap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _SheetFrame(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _Handle(),
          const Text(
            'Bekor qilish',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: _ink,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Buyurtmani bekor qilmoqchimisiz?',
            style: TextStyle(fontSize: 15, color: _muted, height: 1.3),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: _danger,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                HapticFeedback.mediumImpact();
                OrderManager.instance.cancelOrder(widget.order.id);
                Navigator.pop(context, true);
              },
              child: const Text(
                'Buyurtmani bekor qilish',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              "Yo'q",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: _greenDeep,
              ),
            ),
          ),
          _TermsText(termsTap: _termsTap, privacyTap: _privacyTap),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _AmountRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = highlight ? const Color(0xFFE7F6EC) : _sheet;
    final color = highlight ? _greenDeep : _ink;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: highlight ? FontWeight.w800 : FontWeight.w600,
                color: color,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: highlight ? 16.5 : 14.5,
              fontWeight: FontWeight.w800,
              color: color,
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _MethodTile extends StatelessWidget {
  final bool selected;
  final VoidCallback onTap;
  final Widget leading;
  final String title;

  const _MethodTile({
    required this.selected,
    required this.onTap,
    required this.leading,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFFF3FBF5) : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? _green : _line,
              width: selected ? 1.6 : 1.2,
            ),
          ),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: _ink,
                  ),
                ),
              ),
              _RadioDot(selected: selected),
            ],
          ),
        ),
      ),
    );
  }
}

class _RadioDot extends StatelessWidget {
  final bool selected;

  const _RadioDot({required this.selected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? _green : const Color(0xFFD0D5DD),
          width: 1.7,
        ),
      ),
      child: selected
          ? Center(
              child: Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: _green,
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}

class _PaymeMark extends StatelessWidget {
  const _PaymeMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF00C4CC),
        borderRadius: BorderRadius.circular(7),
      ),
      child: const Text(
        'payme',
        style: TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
      ),
    );
  }
}

class _ClickMark extends StatelessWidget {
  const _ClickMark();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: const BoxDecoration(
            color: Color(0xFF1F6BFF),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final bool enabled;
  final bool loading;
  final VoidCallback onPressed;

  const _PrimaryButton({
    required this.label,
    required this.enabled,
    required this.loading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: enabled || loading ? _greenDeep : const Color(0xFFE7EAEF),
          disabledBackgroundColor: const Color(0xFFE7EAEF),
          foregroundColor: Colors.white,
          disabledForegroundColor: const Color(0xFF98A2B3),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: enabled ? onPressed : (loading ? () {} : null),
        child: loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: Colors.white,
                ),
              )
            : Text(
                label,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
      ),
    );
  }
}

class _TermsText extends StatelessWidget {
  final TapGestureRecognizer termsTap;
  final TapGestureRecognizer privacyTap;

  const _TermsText({required this.termsTap, required this.privacyTap});

  @override
  Widget build(BuildContext context) {
    const base = TextStyle(fontSize: 12, height: 1.45, color: Color(0xFF98A2B3));
    const link = TextStyle(
      fontSize: 12,
      height: 1.45,
      color: _greenDeep,
      fontWeight: FontWeight.w700,
      decoration: TextDecoration.underline,
      decorationColor: _greenDeep,
    );
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          const TextSpan(text: 'Davom etish orqali siz '),
          TextSpan(text: 'Foydalanish shartlari', recognizer: termsTap, style: link),
          const TextSpan(text: ' va '),
          TextSpan(text: 'Maxfiylik siyosati', recognizer: privacyTap, style: link),
          const TextSpan(text: 'ni qabul qilasiz.'),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
