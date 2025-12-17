// lib/screens/category_screen.dart
import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'recipe_detail_screen.dart';

class CategoryScreen extends StatelessWidget {
  static const routeName = '/category';
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // استقبال البيانات الممررة عبر الـ Navigation
    final routeArgs =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    final categoryName = routeArgs['categoryName']!;
    final categoryKey = routeArgs['categoryKey']!;

    // تصفية الوصفات بناءً على التصنيف المختار
    final categoryRecipes = dummyRecipes.where((recipe) {
      return recipe.category == categoryKey;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text(categoryName)),
      body: ListView.builder(
        itemCount: categoryRecipes.length,
        itemBuilder: (ctx, i) {
          final recipe = categoryRecipes[i];
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 4,
            child: ListTile(
              // Navigation
              onTap: () {
                Navigator.of(
                  context,
                ).pushNamed(RecipeDetailScreen.routeName, arguments: recipe);
              },
              leading: CircleAvatar(
                backgroundImage: NetworkImage(recipe.imageUrl),
              ),
              title: Text(
                recipe.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${recipe.duration} دقيقة'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}
