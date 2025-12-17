// lib/screens/onboarding_screen.dart
import 'package:flutter/material.dart';
import 'recipe_list_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(
              Icons.restaurant_menu,
              size: 100,
              color: Colors.blueGrey,
            ),
            const SizedBox(height: 20),
            const Text(
              'مرحبًا بك في دليل الوصفات!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'تصفح مئات الوصفات اللذيذة.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // Navigation: الانتقال إلى الشاشة الرئيسية (List)
                Navigator.of(
                  context,
                ).pushReplacementNamed(RecipeListScreen.routeName);
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                backgroundColor: Colors.blueGrey,
                foregroundColor: Colors.white,
              ),
              child: const Text('ابدأ الآن'),
            ),
          ],
        ),
      ),
    );
  }
}
