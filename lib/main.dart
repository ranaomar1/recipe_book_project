// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/favorites_provider.dart';
import 'screens/recipe_list_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/search_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/recipe_detail_screen.dart';
import 'screens/category_screen.dart'; // سنستخدم نفس الشاشة مع بيانات مختلفة

void main() {
  runApp(const RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    // نغلف التطبيق بـ ChangeNotifierProvider
    return ChangeNotifierProvider(
      create: (ctx) => FavoritesProvider(),
      child: MaterialApp(
        title: 'Recipe Book',
        theme: ThemeData(
          primarySwatch: Colors.blueGrey,
          // تحديد لون الـ AppBar و الخلفية لتناسق أفضل
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 1,
          ),
          scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        ),
        // البدء بشاشة الترحيب
        home: const OnboardingScreen(),
        // تعريف الـ Routes للـ Navigation
        routes: {
          RecipeListScreen.routeName: (ctx) => const RecipeListScreen(),
          RecipeDetailScreen.routeName: (ctx) => const RecipeDetailScreen(),
          FavoritesScreen.routeName: (ctx) => const FavoritesScreen(),
          SearchScreen.routeName: (ctx) => const SearchScreen(),
          CategoryScreen.routeName: (ctx) => const CategoryScreen(),
        },
      ),
    );
  }
}
