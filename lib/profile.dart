import 'package:flutter/material.dart';
import 'package:flutter_application_food_delivry/welcome_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),

            // 🔹 صورة البروفايل
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/img/profile.png"),
            ),
            const SizedBox(height: 12),

            // 🔹 الاسم + الايميل
            const Text(
              "Katty Berry",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "kattyberry@gmail.com",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),

            const SizedBox(height: 30),

            // 🔹 القائمة
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  _buildMenuItem(Icons.person, "My Profile"),
                  _buildMenuItem(Icons.receipt_long, "My Orders"),
                  _buildMenuItem(Icons.location_on, "Delivery Address"),
                  _buildMenuItem(Icons.credit_card, "Payments Methods"),
                  _buildMenuItem(Icons.mail, "Contact Us"),
                  _buildMenuItem(Icons.settings, "Settings"),
                  _buildMenuItem(Icons.help_outline, "Help & FAQ"),
                ],
              ),
            ),

            // 🔹 زر تسجيل الخروج
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const WelcomePage(),
                          ),
                        );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 217, 162, 11),
                  side: const BorderSide(color: Colors.orange),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                icon: const Icon(Icons.logout, color:Colors.orange),
                label: const Text(
                  "Log out",
                  style: TextStyle(
                      color: Colors.orange, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 عنصر القائمة
  Widget _buildMenuItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      onTap: () {
        // هنا تعمل Navigation للصفحة المطلوبة
      },
    );
  }
}
