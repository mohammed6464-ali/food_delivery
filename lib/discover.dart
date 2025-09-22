import 'package:flutter/material.dart';
import 'package:flutter_application_food_delivry/food_detail.dart';

// ======================= Discover Page =======================
class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 العنوان فوق
              Row(
                children: const [
                  Icon(Icons.home, color: Colors.orange),
                  SizedBox(width: 8),
                  Text(
                    "Home, ",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    "Jl. Soekarno Hatta 15A",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  Icon(Icons.keyboard_arrow_down, color: Colors.red),
                ],
              ),

              const SizedBox(height: 20),

              // 🔹 Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Get your 30% daily\n discount now!",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                      ),
                      child: const Text(
                        "Order now",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Fastest delivery
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Fastest delivery 🔥",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "See all",
                    style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildFoodCard(
                      context: context,
                      image: "assets/img/food1.jpeg",
                      title: "Crazy tacko",
                      subtitle: "Delicouse tackos, appetizing snacks...",
                      price: "€3.00",
                      time: "40-50min",
                      rating: "9.5",
                    ),
                    const SizedBox(width: 12),
                    _buildFoodCard(
                      context: context,
                      image: "assets/img/food2.jpeg",
                      title: "La Salad",
                      subtitle: "Fresh and healthy salad for you...",
                      price: "€2.00",
                      time: "30-40min",
                      rating: "9.2",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Popular items
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Popular items 👏",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "See all",
                    style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
                children: [
                  _buildFoodCard(
                    context: context,
                    image: "assets/img/food3.jpeg",
                    title: "Noodles",
                    subtitle: "Hot & spicy noodles",
                    price: "€4.50",
                    time: "20-30min",
                    rating: "9.1",
                  ),
                  _buildFoodCard(
                    context: context,
                    image: "assets/img/food1.jpeg",
                    title: "Burger",
                    subtitle: "Juicy beef burger",
                    price: "€5.00",
                    time: "25-35min",
                    rating: "9.0",
                  ),
                  _buildFoodCard(
                    context: context,
                    image: "assets/img/egg1.jpeg",
                    title: "Pizza",
                    subtitle: "Cheesy hot pizza",
                    price: "€6.50",
                    time: "30-40min",
                    rating: "9.3",
                  ),
                  _buildFoodCard(
                    context: context,
                    image: "assets/img/food2.jpeg",
                    title: "Chicken",
                    subtitle: "Crispy fried chicken",
                    price: "€4.00",
                    time: "20-25min",
                    rating: "8.9",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 الكارت
  static Widget _buildFoodCard({
    required BuildContext context,
    required String image,
    required String title,
    required String subtitle,
    required String price,
    required String time,
    required String rating,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FoodDetailsPage(
              image: image,
              title: title,
              subtitle: subtitle,
              price: price,
              time: time,
              rating: rating,
            ),
          ),
        );
      },
      child: Container(
        width: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              spreadRadius: 2,
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                image,
                height: 110,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.delivery_dining,
                              size: 14, color: Colors.orange),
                          const SizedBox(width: 2),
                          Text(price, style: const TextStyle(fontSize: 11)),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.timer,
                              size: 14, color: Colors.orange),
                          const SizedBox(width: 2),
                          Text(time, style: const TextStyle(fontSize: 11)),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star,
                              size: 14, color: Colors.orange),
                          const SizedBox(width: 2),
                          Text(rating, style: const TextStyle(fontSize: 11)),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

