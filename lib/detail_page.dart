import 'package:flutter/material.dart';
import 'package:flutter_application_car_parts/cheack_out.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderReviewPage extends StatefulWidget {
  const OrderReviewPage({super.key});

  @override
  State<OrderReviewPage> createState() => _OrderReviewPageState();
}

class _OrderReviewPageState extends State<OrderReviewPage> {
  // ✅ عدادات لكل منتج
  int qty1 = 1;
  int qty2 = 1;
  int qty3 = 1;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // ✅ صفحة بالكامل عربي
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            "مراجعة الطلب",
            style: GoogleFonts.tajawal(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCartItem(
                      image: "assets/img/5.png",
                      name: "قرص مكابح",
                      brand: "Toyota",
                      price: 120,
                      quantity: qty1,
                      onAdd: () => setState(() => qty1++),
                      onRemove: () {
                        if (qty1 > 1) setState(() => qty1--);
                      },
                    ),
                    const Divider(height: 30),
                    _buildCartItem(
                      image: "assets/img/6.png",
                      name: "شمعة إشعال",
                      brand: "BMW",
                      price: 75,
                      quantity: qty2,
                      onAdd: () => setState(() => qty2++),
                      onRemove: () {
                        if (qty2 > 1) setState(() => qty2--);
                      },
                    ),
                    const Divider(height: 30),
                    _buildCartItem(
                      image: "assets/img/7.png",
                      name: "مولد كهربائي",
                      brand: "Audi",
                      price: 230,
                      quantity: qty3,
                      onAdd: () => setState(() => qty3++),
                      onRemove: () {
                        if (qty3 > 1) setState(() => qty3--);
                      },
                    ),
                    const SizedBox(height: 30),

                    // 💵 المجموع
                    _buildSummaryRow("المجموع الفرعي", "${_calculateSubtotal()} ريال"),
                    const SizedBox(height: 8),
                    _buildSummaryRow("الضريبة", "${_calculateTax()} ريال"),
                    const SizedBox(height: 8),
                    _buildSummaryRow("الإجمالي", "${_calculateTotal()} ريال", bold: true),
                  ],
                ),
              ),
            ),

            // 🟦 زر الإتمام ظاهر وثابت في الأسفل
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const CheckoutPage(), // ← اسم صفحة تسجيل الدخول
    ),
  );},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E6AE5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "إتمام الشراء",
                      style: GoogleFonts.tajawal(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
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
    );
  }

  // 📊 حسابات السعر
  double _calculateSubtotal() {
    return qty1 * 120 + qty2 * 75 + qty3 * 230;
  }
double _calculateTax() {
  return double.parse((_calculateSubtotal() * 0.15).toStringAsFixed(2));
}

double _calculateTotal() {
  return double.parse((_calculateSubtotal() + (_calculateSubtotal() * 0.15)).toStringAsFixed(2));
}


  // 🛒 كارت المنتج
  Widget _buildCartItem({
    required String image,
    required String name,
    required String brand,
    required int price,
    required int quantity,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ✅ صورة المنتج
        Image.asset(image, height: 60),
        const SizedBox(width: 16),

        // ✅ معلومات المنتج
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: GoogleFonts.tajawal(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                brand,
                style: GoogleFonts.tajawal(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "ريال $price",
                style: GoogleFonts.tajawal(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // ➕➖ عدد القطع
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.grey[200],
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: onAdd,
                icon: const Icon(Icons.add, size: 18),
              ),
              Text(
                "$quantity",
                style: GoogleFonts.tajawal(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: onRemove,
                icon: const Icon(Icons.remove, size: 18),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // 📊 صف المجموع
  Widget _buildSummaryRow(String label, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.tajawal(
            fontSize: 16,
            fontWeight: bold ? FontWeight.bold : FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.tajawal(
            fontSize: bold ? 20 : 16,
            fontWeight: bold ? FontWeight.bold : FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
