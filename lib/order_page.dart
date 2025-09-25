import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // ✅ عربي
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            "المنتجات التي تم شراؤها",
            style: GoogleFonts.tajawal(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildOrderDate("21 أبريل 2024"),
                _buildOrderItem(
                  context,
                  image: "assets/img/5.png",
                  name: "قرص مكابح",
                  brand: "Toyota",
                  price: "120",
                  quantity: "1",
                  status: "التوصيل",
                  showTrackButton: true,
                ),
                const SizedBox(height: 12),
                _buildOrderItem(
                  context,
                  image: "assets/img/6.png",
                  name: "شمعة احتراق",
                  brand: "BMW",
                  price: "75",
                  quantity: "2",
                  status: "في الجهة",
                ),
                const SizedBox(height: 12),
                _buildOrderItem(
                  context,
                  image: "assets/img/8.png",
                  name: "وشي احتراق",
                  brand: "Ford",
                  price: "200",
                  quantity: "1",
                  status: "قيد التنفيذ",
                ),
                const SizedBox(height: 30),
                _buildOrderDate("2 فبراير 2024"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderDate(String date) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        date,
        style: GoogleFonts.tajawal(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.grey[700],
        ),
      ),
    );
  }

  Widget _buildOrderItem(
    BuildContext context, {
    required String image,
    required String name,
    required String brand,
    required String price,
    required String quantity,
    required String status,
    bool showTrackButton = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المنتج
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              image,
              height: 70,
              width: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),

          // معلومات المنتج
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
                const SizedBox(height: 4),
                Text(
                  brand,
                  style: GoogleFonts.tajawal(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "السعر: $price ر.س",
                  style: GoogleFonts.tajawal(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "الكمية: $quantity",
                  style: GoogleFonts.tajawal(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "الحالة: $status",
                  style: GoogleFonts.tajawal(
                    fontSize: 16,
                    color: status == "التوصيل"
                        ? Colors.green
                        : status == "قيد التنفيذ"
                            ? Colors.orange
                            : Colors.blueGrey,
                  ),
                ),

                // ✅ زر التتبع لو مفعل
                if (showTrackButton) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(
                              "📦 تتبع الشحنة",
                              style: GoogleFonts.tajawal(
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                            content: Text(
                              "جاري تتبع الطلب... 🚚",
                              style: GoogleFonts.tajawal(fontSize: 16),
                              textAlign: TextAlign.center,
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text(
                                  "إغلاق",
                                  style: GoogleFonts.tajawal(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E6AE5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "تتبع الشحنة",
                        style: GoogleFonts.tajawal(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
