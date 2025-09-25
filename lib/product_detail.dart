import 'package:flutter/material.dart';
import 'package:flutter_application_car_parts/cart_page.dart';
import 'package:flutter_application_car_parts/models/cart_item.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductDetailsPage extends StatelessWidget {
  final String image;
  final String name;
  final String brand;
  final String description;
  final String price;

  const ProductDetailsPage({
    super.key,
    required this.image,
    required this.name,
    required this.brand,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality( // ✅ RTL لكل الصفحة
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🖼️ صورة المنتج
              Center(
                child: Image.asset(
                  image,
                  height: 220,
                ),
              ),
              const SizedBox(height: 20),

              // 📛 اسم المنتج والماركة
              Text(
                name,
                style: GoogleFonts.tajawal(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                brand,
                style: GoogleFonts.tajawal(
                  fontSize: 18,
                  color: Colors.grey[700],
                ),
              ),

              const SizedBox(height: 8),

              // 🌟 التقييم (ثابت مبدئيًا)
              Row(
                children: List.generate(
                  5,
                  (index) =>
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                ),
              ),

              const SizedBox(height: 20),

              // 📜 الوصف
              Text(
                "الوصف",
                style: GoogleFonts.tajawal(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: GoogleFonts.tajawal(
                  fontSize: 16,
                  color: Colors.black87,
                  height: 1.5,
                ),
              ),

              const Spacer(),

              // 💵 السعر + زر الإضافة
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "$price ر.س",
                    style: GoogleFonts.tajawal(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ReviewCartPage(
        cartItems: [
          CartItem(
            image: image,
            name: name,
            brand: brand,
            price: double.parse(price),
          ),
        ],
      ),
    ),
  );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E6AE5),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "أضف إلى السلة",
                      style: GoogleFonts.tajawal(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
