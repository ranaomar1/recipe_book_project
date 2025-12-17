// lib/screens/recipe_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/recipe.dart';
import '../providers/favorites_provider.dart';

class RecipeDetailScreen extends StatelessWidget {
  static const routeName = '/recipe-detail';
  const RecipeDetailScreen({super.key});

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
        ),
      ),
    );
  }

  Widget _buildList(List<String> items) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items.asMap().entries.map((entry) {
          int index = entry.key + 1;
          String item = entry.value;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Text('$index. $item', style: const TextStyle(fontSize: 16)),
          );
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // استقبال البيانات الممررة عبر الـ Navigation
    final recipe = ModalRoute.of(context)!.settings.arguments as Recipe;

    return Scaffold(
      appBar: AppBar(title: Text(recipe.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // صورة الوصفة
            SizedBox(
              height: 250,
              width: double.infinity,
              child: Image.network(recipe.imageUrl, fit: BoxFit.cover),
            ),
            _buildSectionTitle('المكونات:'),
            _buildList(recipe.ingredients),
            const Divider(),
            _buildSectionTitle('طريقة التحضير:'),
            _buildList(recipe.steps),
            const SizedBox(height: 50),
          ],
        ),
      ),
      // زر العائمة (Floating Action Button) لإدارة حالة المفضلة
      floatingActionButton: Consumer<FavoritesProvider>(
        builder: (ctx, favoritesData, child) {
          final isFav = favoritesData.isFavorite(recipe.id);
          return FloatingActionButton(
            heroTag: recipe.id,
            backgroundColor: isFav ? Colors.red : Colors.blueGrey,
            onPressed: () {
              // State Management: تغيير الحالة
              favoritesData.toggleFavorite(recipe);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isFav ? 'تمت الإزالة من المفضلة' : 'تمت الإضافة للمفضلة',
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            child: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
            ),
          );
        },
      ),
    );
  }
}
