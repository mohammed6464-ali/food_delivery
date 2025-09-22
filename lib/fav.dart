import 'package:flutter/material.dart';

class FavPage extends StatefulWidget {
  const FavPage({super.key});

  @override
  State<FavPage> createState() => _FavPageState();
}

class _FavPageState extends State<FavPage> {
  int selectedTab = 0; // 0 = Food Items, 1 = Restaurants

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Search Bar
              TextField(
                decoration: InputDecoration(
                  hintText: "Search",
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  filled: true,
                  fillColor: Colors.grey[200],
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 🔹 Tabs
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.black26),
                ),
                child: Row(
                  children: [
                    _buildTab("Food Items", 0),
                    _buildTab("Restaurants", 1),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Content
              Expanded(
                child: ListView(
                  children: [
                    _buildFoodCard(
                      image: "assets/img/food2.jpeg",
                      title: "the best onine",
                      subtitle: "A seafood lover's dream",
                      restaurant: "Crazy Pizza spot",
                      price: "€€€€",
                      time: "20-50min",
                      rating: "8.7",
                    ),
                    _buildFoodCard(
                      image: "assets/img/food3.jpeg",
                      title: "fish and shrimp",
                      subtitle: "Velvety caramelized delight",
                      restaurant: "La Pasta House",
                      price: "€€€€",
                      time: "40-50min",
                      rating: "9.5",
                    ),
                    _buildFoodCard(
                      image: "assets/img/food1.jpeg",
                      title: "chickien",
                      subtitle: "Velvety caramelized delight",
                      restaurant: "La Pasta House",
                      price: "€€€€",
                      time: "40-50min",
                      rating: "9.5",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Tab Widget
  Widget _buildTab(String label, int index) {
    final bool isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.orange : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Food Card
  Widget _buildFoodCard({
    required String image,
    required String title,
    required String subtitle,
    required String restaurant,
    required String price,
    required String time,
    required String rating,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
          // الصورة + أيقونة Favorite
          Stack(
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
              Positioned(
                right: 12,
                top: 12,
                child: CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: const Icon(Icons.favorite_border,
                      color: Colors.white, size: 20),
                ),
              ),
            ],
          ),

          // النصوص والتفاصيل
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
                  style: const TextStyle(
                      fontSize: 13, color: Colors.black54),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.store,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(restaurant,
                            style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.euro,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(price, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.timer,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(time, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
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
