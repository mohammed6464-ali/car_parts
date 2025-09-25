import 'package:flutter/material.dart';
import 'package:flutter_application_car_parts/cart_page.dart';
import 'package:flutter_application_car_parts/models/cart_item.dart';
import 'package:flutter_application_car_parts/product_detail.dart';
import 'package:google_fonts/google_fonts.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFB),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🏷️ العنوان الرئيسي
                Text(
                  "قطع غيار\nالسيارات",
                  style: GoogleFonts.tajawal(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 20),

                // 🔍 شريط البحث
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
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
                    children: [
                      Expanded(
                        child: TextField(
                          textAlign: TextAlign.right,
                          decoration: InputDecoration(
                            hintText: "البحث",
                            hintStyle: GoogleFonts.tajawal(color: Colors.grey),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(Icons.search, color: Colors.grey),
                    ],
                  ),
                ),
                const SizedBox(height: 25),

                // 📂 الكاتيجوري
                SizedBox(
                  height: 90,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildCategoryItem("assets/img/1.png", "المحرك"),
                      _buildCategoryItem("assets/img/2.png", "الفرامل"),
                      _buildCategoryItem("assets/img/3.png", "العروض"),
                      _buildCategoryItem("assets/img/4.png", "ميكانيكا"),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 📦 أشهر المنتجات
                Text(
                  "أشهر المنتجات",
                  style: GoogleFonts.tajawal(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),

                // 🛒 المنتجات
                GridView.builder(
                  itemCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    mainAxisExtent: 260,
                  ),
                  itemBuilder: (context, index) {
                    final products = [
                      {
                        "image": "assets/img/5.png",
                        "name": "قرص مكابح",
                        "brand": "Toyota",
                        "price": "120",
                      },
                      {
                        "image": "assets/img/6.png",
                        "name": "شمعة احتراق",
                        "brand": "BMW",
                        "price": "75",
                      },
                      {
                        "image": "assets/img/7.png",
                        "name": "ممتص صدمات",
                        "brand": "Ford",
                        "price": "200",
                      },
                      {
                        "image": "assets/img/8.png",
                        "name": "دينمو",
                        "brand": "Audi",
                        "price": "250",
                      },
                    ];

                    final product = products[index];
                    return _buildProductCard(
                      context: context,
                      image: product["image"]!,
                      name: product["name"]!,
                      brand: product["brand"]!,
                      price: product["price"]!,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 📁 عنصر الكاتيجوري
  Widget _buildCategoryItem(String image, String label) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(left: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 36),
          const SizedBox(height: 6),
          Text(
            label,
            style: GoogleFonts.tajawal(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // 📦 كارت المنتج
  Widget _buildProductCard({
    required BuildContext context,
    required String image,
    required String name,
    required String brand,
    required String price,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsPage(
              image: image,
              name: name,
              brand: brand,
              price: price, 
              description: '',
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.asset(image, height: 80)),
            const SizedBox(height: 12),
            Text(
              name,
              style: GoogleFonts.tajawal(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              brand,
              style: GoogleFonts.tajawal(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const Spacer(),
            Text(
              "ر.س $price",
              style: GoogleFonts.tajawal(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 36,
              child: ElevatedButton(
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
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  textDirection: TextDirection.rtl,
                  children: [
                    Text(
                      "أضف إلى السلة",
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.tajawal(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.shopping_cart_outlined,
                      size: 14,
                      color: Colors.white,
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
