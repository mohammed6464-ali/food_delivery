import 'package:flutter/material.dart';
import 'package:flutter_application_food_delivry/cheack_out_page.dart';

class FoodDetailsPage extends StatefulWidget {
  final String image;
  final String title;
  final String subtitle;
  final String price;
  final String time;
  final String rating;

  const FoodDetailsPage({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.time,
    required this.rating,
  });

  @override
  State<FoodDetailsPage> createState() => _FoodDetailsPageState();
}

class _FoodDetailsPageState extends State<FoodDetailsPage> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 صورة الأكل + أزرار فوق
            Stack(
              children: [
                Container(
                  color: Colors.orange.shade50,
                  child: Image.asset(widget.image,
                      width: double.infinity, height: 250, fit: BoxFit.cover),
                ),
                Positioned(
                  top: 16,
                  left: 16,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),

            // 🔹 تفاصيل الأكل
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // الاسم + الفيفوريت
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const Icon(Icons.favorite_border, color: Colors.orange),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.subtitle,
                      style:
                          const TextStyle(fontSize: 14, color: Colors.black54),
                    ),

                    const SizedBox(height: 8),

                    // السعر
                    Row(
                      children: [
                        Text(
                          widget.price,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.red),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "€8,50",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black38,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Add more
                    const Text(
                      "Add more",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    _buildExtraItem("assets/img/cheese.jpeg", "Parmesan cheese",
                        "+€2,50"),
                    _buildExtraItem("assets/img/suces.jpeg", "Sauce", "+€1,50"),

                    const Divider(height: 40),

                    // Package
                    const Text(
                      "Package",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    _buildExtraItem("assets/img/cheese.jpeg", "Package box cost",
                        "+€0,50", selected: true),
                  ],
                ),
              ),
            ),

            // 🔹 أسفل الصفحة
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      spreadRadius: 2,
                      offset: Offset(0, -2))
                ],
              ),
              child: Row(
                children: [
                  // زرار - العدد +
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            if (quantity > 1) {
                              setState(() {
                                quantity--;
                              });
                            }
                          },
                          icon: const Icon(Icons.remove, color: Colors.orange),
                        ),
                        Text(
                          quantity.toString(),
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              quantity++;
                            });
                          },
                          icon: const Icon(Icons.add, color: Colors.orange),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  // زرار Add to order
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                          Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OrderPage(
             /* image: image,
              title: title,
              subtitle: subtitle,
              price: price,
              time: time,
              rating: rating,*/
            ),
          ),
        );
                      },
                      child: const Text(
                        "Add to order",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // 🔹 ويدجت للإضافات
  Widget _buildExtraItem(String img, String title, String price,
      {bool selected = false}) {
    return ListTile(
      leading: Image.asset(img, width: 40, height: 40),
      title: Text(title),
      trailing: Text(price,
          style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87)),
      minLeadingWidth: 30,
    );
  }
}
