import 'package:flutter/material.dart';

class RestaurantsPage extends StatelessWidget {
  const RestaurantsPage({super.key});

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
              // 🔹 الهيدر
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
                  Spacer(),
                  Icon(Icons.tune, color: Colors.black87), // أيقونة فلتر
                  SizedBox(width: 12),
                  Icon(Icons.view_list, color: Colors.black87), // أيقونة عرض
                ],
              ),

              const SizedBox(height: 20),

              // 🔹 العنوان
              const Text(
                "Restaurants",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Categories
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Categories",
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
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildCategoryCard("assets/img/food1.jpeg", "Brunch", "94 places"),
                    const SizedBox(width: 12),
                    _buildCategoryCard("assets/img/food2.jpeg", "Sea food", "43 places"),
                    const SizedBox(width: 12),
                    _buildCategoryCard("assets/img/food3.jpeg", "Dessert", "38 places"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 All Restaurants
              const Text(
                "All restaurants",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              _buildRestaurantCard(
                image: "assets/img/food3.jpeg",
                title: "Tasty bowl",
                subtitle: "Choose from a variety of bowl options and tas..",
                price: "€1,00",
                cost: "€€€€",
                time: "40-50min",
                rating: "9.2",
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 كارت التصنيفات
  static Widget _buildCategoryCard(String image, String title, String places) {
    return Container(
      width: 120,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Image.asset(
              image,
              height: 60,
              width: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Text(
            places,
            style: const TextStyle(
                color: Colors.black54, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // 🔹 كارت المطاعم
  static Widget _buildRestaurantCard({
    required String image,
    required String title,
    required String subtitle,
    required String price,
    required String cost,
    required String time,
    required String rating,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.black54, fontSize: 13),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.delivery_dining,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 2),
                        Text(price, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.euro, size: 14, color: Colors.orange),
                        const SizedBox(width: 2),
                        Text(cost, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.timer,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 2),
                        Text(time, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 2),
                        Text(rating, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
