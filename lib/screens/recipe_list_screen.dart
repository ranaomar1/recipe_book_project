// lib/screens/recipe_list_screen.dart
import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'recipe_detail_screen.dart';
import 'favorites_screen.dart';
import 'search_screen.dart';
import 'category_screen.dart';

class RecipeListScreen extends StatelessWidget {
  static const routeName = '/recipes-list';
  const RecipeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // قائمة التصنيفات لـ Drawer
    const categories = {
      'Salad': 'سلطات',
      'Soup': 'شوربات',
      'Dessert': 'حلويات',
      'Main Dish': 'أطباق رئيسية',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('جميع الوصفات'),
        actions: <Widget>[
          // Navigation: زر البحث
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.of(context).pushNamed(SearchScreen.routeName);
            },
          ),
        ],
      ),
      // Drawer لتنظيم الـ Navigation
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blueGrey),
              child: Text(
                'القوائم الرئيسية',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            // Navigation: المفضلة
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('المفضلة'),
              onTap: () {
                Navigator.of(context).pushNamed(FavoritesScreen.routeName);
              },
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'التصنيفات',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            // Navigation: شاشات التصنيفات (4 شاشات)
            ...categories.entries.map((entry) {
              return ListTile(
                leading: const Icon(Icons.category),
                title: Text(entry.value),
                onTap: () {
                  Navigator.of(context).pushNamed(
                    CategoryScreen.routeName,
                    // تمرير البيانات لـ Navigation
                    arguments: {
                      'categoryName': entry.value,
                      'categoryKey': entry.key,
                    },
                  );
                },
              );
            }).toList(),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: dummyRecipes.length,
        itemBuilder: (ctx, i) {
          final recipe = dummyRecipes[i];
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 4,
            child: ListTile(
              // Navigation: الانتقال إلى شاشة التفاصيل
              onTap: () {
                Navigator.of(context).pushNamed(
                  RecipeDetailScreen.routeName,
                  arguments: recipe, // تمرير الوصفة كاملة
                );
              },
              leading: CircleAvatar(
                backgroundImage: NetworkImage(recipe.imageUrl),
              ),
              title: Text(
                recipe.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${recipe.category} | ${recipe.duration} دقيقة'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}
