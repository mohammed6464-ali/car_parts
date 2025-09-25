// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_application_car_parts/bottom_page.dart';
import 'package:google_fonts/google_fonts.dart';

enum PaymentMethod { card, applePay, cod }

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  // اختيار طريقة الدفع
  PaymentMethod _method = PaymentMethod.card;

  // حقول البطاقة
  final _nameCtrl = TextEditingController();
  final _numberCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _numberCtrl.dispose();
    _expiryCtrl.dispose();
    _cvvCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // RTL عربي
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            'الدفع',
            style: GoogleFonts.tajawal(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              fontSize: 24,
            ),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.black87),
        ),

        // زر ثابت بأسفل الشاشة
        bottomNavigationBar: SafeArea(
          minimum: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _onPayNow,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E6AE5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'ادفع الآن',
                style: GoogleFonts.tajawal(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            20,
            8,
            20,
            120,
          ), // مساحة للزر السفلي
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle('مختصر الطلب'),
              const SizedBox(height: 12),
              _orderSummaryCard(),

              const SizedBox(height: 24),
              _sectionTitle('تفاصيل الدفع'),
              const SizedBox(height: 12),
              _paymentMethodsCard(),

              const SizedBox(height: 24),
              _sectionTitle('تفاصيل البطاقة'),
              const SizedBox(height: 12),
              _cardForm(enabled: _method == PaymentMethod.card),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- UI Helpers ----------------

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: GoogleFonts.tajawal(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _container(Widget child, {EdgeInsets? padding}) {
    return Container(
      padding: padding ?? const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE9EEF5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  // ---------- ملخص الطلب (ثابت) ----------
  Widget _orderSummaryCard() {
    return _container(
      Column(
        children: [
          _orderRow(
            image: 'assets/img/5.png',
            title: 'قرص مكابح',
            brand: 'Toyota',
            price: 120,
          ),
          const Divider(height: 18),
          _orderRow(
            image: 'assets/img/6.png',
            title: 'شمعة احتراق',
            brand: 'BMW',
            price: 75,
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }

  Widget _orderRow({
    required String image,
    required String title,
    required String brand,
    required double price,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.tajawal(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                brand,
                style: GoogleFonts.tajawal(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'ريال ${price.toStringAsFixed(0)}',
                style: GoogleFonts.tajawal(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(image, height: 48, width: 48, fit: BoxFit.contain),
        ),
      ],
    );
  }

  // ---------- طرق الدفع ----------
  Widget _paymentMethodsCard() {
    return _container(
      Column(
        children: [
          _paymentTile(
            method: PaymentMethod.card,
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _brandChip('VISA'),
                const SizedBox(width: 6),
                _brandChip('Mastercard'),
              ],
            ),
            title: 'بطاقة فيزا / ماستركارد',
          ),
          const Divider(height: 10),
          _paymentTile(
            method: PaymentMethod.applePay,
            leading: const Icon(Icons.apple, size: 22),
            title: 'Apple Pay',
          ),
          const Divider(height: 10),
          _paymentTile(
            method: PaymentMethod.cod,
            leading: const Icon(Icons.payments_outlined, size: 22),
            title: 'الدفع عند الاستلام',
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    );
  }

  Widget _brandChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F4F9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: GoogleFonts.tajawal(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _paymentTile({
    required PaymentMethod method,
    required Widget leading,
    required String title,
  }) {
    final active = _method == method;
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () => setState(() => _method = method),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.tajawal(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Radio<PaymentMethod>(
              value: method,
              groupValue: _method,
              onChanged: (v) => setState(() => _method = v!),
              activeColor: const Color(0xFF1E6AE5),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- نموذج البطاقة ----------
  Widget _cardForm({required bool enabled}) {
    InputDecoration deco(String hint, {IconData? icon}) {
      return InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.tajawal(color: Colors.grey[500]),
        filled: true,
        fillColor: enabled ? const Color(0xFFF7F9FC) : const Color(0xFFF2F3F6),
        enabled: enabled,
        prefixIcon: icon == null ? null : Icon(icon),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE4E9F1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE4E9F1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF1E6AE5), width: 1.4),
        ),
      );
    }

    return Column(
      children: [
        TextField(
          controller: _nameCtrl,
          enabled: enabled,
          decoration: deco('اسم حامل البطاقة', icon: Icons.person_outline),
          style: GoogleFonts.tajawal(),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _numberCtrl,
          enabled: enabled,
          keyboardType: TextInputType.number,
          decoration: deco('رقم البطاقة', icon: Icons.credit_card),
          style: GoogleFonts.tajawal(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _expiryCtrl,
                enabled: enabled,
                keyboardType: TextInputType.datetime,
                decoration: deco('MM/YY'),
                style: GoogleFonts.tajawal(),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: _cvvCtrl,
                enabled: enabled,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: deco('CVV'),
                style: GoogleFonts.tajawal(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ---------- عند الضغط على "ادفع الآن" ----------
  void _onPayNow() {
    // إن أردت تحققًا بسيطًا عند اختيار البطاقة
    if (_method == PaymentMethod.card) {
      if (_nameCtrl.text.isEmpty ||
          _numberCtrl.text.isEmpty ||
          _expiryCtrl.text.isEmpty ||
          _cvvCtrl.text.isEmpty) {
        _showDialog(
          title: 'أكمل بيانات البطاقة',
          message: 'من فضلك أدخل جميع حقول البطاقة لإتمام الدفع.',
          success: false,
        );
        return;
      }
    }

    _showDialog(
      title: 'تم الدفع بنجاح',
      message: 'تمت معالجة عملية الدفع الخاصة بك بنجاح 🎉',
      success: true,
    );
  }

  void _showDialog({
    required String title,
    required String message,
    required bool success,
  }) {
    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          title: Text(
            title,
            style: GoogleFonts.tajawal(
              fontWeight: FontWeight.bold,
              color: success
                  ? const Color(0xFF0F9D58)
                  : const Color(0xFFDB4437),
            ),
          ),
          content: Text(message, style: GoogleFonts.tajawal(fontSize: 16)),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // ⬅️ يقفل الـ Dialog
                  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const MainBottomNav(), // ← اسم صفحة تسجيل الدخول
    ),
  );
              },
              child: Text(
                'حسناً',
                style: GoogleFonts.tajawal(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
