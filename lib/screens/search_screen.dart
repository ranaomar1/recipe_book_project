// lib/screens/search_screen.dart
import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'recipe_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  static const routeName = '/search';
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _searchText = '';

  @override
  Widget build(BuildContext context) {
    // منطق البحث: تصفية القائمة بناءً على النص
    final filteredRecipes = dummyRecipes.where((recipe) {
      return recipe.title.toLowerCase().contains(_searchText.toLowerCase()) ||
          recipe.category.toLowerCase().contains(_searchText.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: const InputDecoration(
            hintText: 'ابحث عن وصفة أو تصنيف',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.black54),
          ),
          autofocus: true,
          style: const TextStyle(color: Colors.black),
          onChanged: (value) {
            setState(() {
              _searchText = value;
            });
          },
        ),
      ),
      body: filteredRecipes.isEmpty && _searchText.isNotEmpty
          ? const Center(child: Text('لا توجد نتائج مطابقة.'))
          : ListView.builder(
              itemCount: filteredRecipes.length,
              itemBuilder: (ctx, i) {
                final recipe = filteredRecipes[i];
                return Card(
                  margin: const EdgeInsets.all(8),
                  elevation: 2,
                  child: ListTile(
                    // Navigation
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        RecipeDetailScreen.routeName,
                        arguments: recipe,
                      );
                    },
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(recipe.imageUrl),
                    ),
                    title: Text(recipe.title),
                    subtitle: Text(recipe.category),
                  ),
                );
              },
            ),
    );
  }
}
