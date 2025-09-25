import 'package:flutter/material.dart';
import 'package:flutter_application_car_parts/cheack_out.dart';
import 'package:flutter_application_car_parts/models/cart_item.dart';
import 'package:google_fonts/google_fonts.dart';


class ReviewCartPage extends StatefulWidget {
  final List<CartItem> cartItems;

  const ReviewCartPage({super.key, required this.cartItems});

  @override
  State<ReviewCartPage> createState() => _ReviewCartPageState();
}

class _ReviewCartPageState extends State<ReviewCartPage> {
  double get totalPrice {
    return widget.cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            "مراجعة الطلب",
            style: GoogleFonts.tajawal(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: widget.cartItems.length,
                  itemBuilder: (context, index) {
                    final item = widget.cartItems[index];
                    return Column(
                      children: [
                        Row(
                          children: [
                            Image.asset(item.image, height: 70, width: 70),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name,
                                      style: GoogleFonts.tajawal(
                                          fontSize: 18, fontWeight: FontWeight.bold)),
                                  Text(item.brand,
                                      style: GoogleFonts.tajawal(
                                          fontSize: 14, color: Colors.grey[600])),
                                  Text("${item.price} ريال",
                                      style: GoogleFonts.tajawal(
                                          fontSize: 16, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                            // ➕➖ أزرار التحكم في الكمية
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove_circle_outline),
                                  onPressed: () {
                                    setState(() {
                                      if (item.quantity > 1) item.quantity--;
                                    });
                                  },
                                ),
                                Text("${item.quantity}",
                                    style: GoogleFonts.tajawal(fontSize: 16)),
                                IconButton(
                                  icon: const Icon(Icons.add_circle_outline),
                                  onPressed: () {
                                    setState(() {
                                      item.quantity++;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Divider(thickness: 1),
                      ],
                    );
                  },
                ),
              ),

              // 🧮 المجموع
              Column(
                children: [
                  _buildTotalRow("المجموع الفرعي", totalPrice),
                  _buildTotalRow("الضريبة", totalPrice * 0.15),
                  const Divider(thickness: 1),
                  _buildTotalRow("الإجمالي", totalPrice * 1.15, isBold: true),
                ],
              ),

              const SizedBox(height: 20),

              // ✅ زر إتمام الشراء
              SizedBox(
                width: double.infinity,
                height: 50,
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTotalRow(String label, double value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.tajawal(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
          Text(
            "${value.toStringAsFixed(2)} ريال",
            style: GoogleFonts.tajawal(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
