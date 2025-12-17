// lib/screens/favorites_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import 'recipe_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  static const routeName = '/favorites';
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // State Management: الاستماع إلى التغييرات في FavoritesProvider
    final favoritesData = Provider.of<FavoritesProvider>(context);

    if (favoritesData.favoriteRecipes.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('المفضلة')),
        body: const Center(child: Text('لا توجد وصفات مفضلة حتى الآن.')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('وصفاتي المفضلة')),
      body: ListView.builder(
        itemCount: favoritesData.favoriteRecipes.length,
        itemBuilder: (ctx, i) {
          final recipe = favoritesData.favoriteRecipes[i];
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
              subtitle: Text('${recipe.category} | ${recipe.duration} دقيقة'),
              trailing: IconButton(
                // State Management: إزالة من المفضلة
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  favoritesData.toggleFavorite(recipe);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
