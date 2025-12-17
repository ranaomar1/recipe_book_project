// lib/models/recipe.dart
class Recipe {
  final String id;
  final String title;
  final String category;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> steps;
  final int duration;

  const Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
    required this.duration,
  });
}

// بيانات وهمية (Dummy Data)
final List<Recipe> dummyRecipes = [
  const Recipe(
    id: 'r1',
    title: 'سلطة السيزر الكلاسيكية',
    category: 'Salad',
    imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c',
    ingredients: ['خس', 'دجاج مشوي', 'صوص سيزر', 'خبز محمص'],
    steps: ['اخلط الخس', 'اضف الدجاج', 'ضع الصوص'],
    duration: 15,
  ),
  const Recipe(
    id: 'r2',
    title: 'شوربة عدس بالشعرية',
    category: 'Soup',
    imageUrl:
        'https://tse3.mm.bing.net/th/id/OIP.j-1XSe7pmPZfpqm4VH9RsQHaD4?cb=ucfimg2&ucfimg=1&w=1200&h=630&rs=1&pid=ImgDetMain&o=7&rm=3',
    ingredients: ['عدس', 'ماء', 'شعرية', 'بهارات'],
    steps: ['اسلق العدس', 'اضف الماء', 'تبّل', 'اضف الشعرية'],
    duration: 45,
  ),
  // أضف 6 وصفات أخرى على الأقل لتغطية 8+ شاشات (بما في ذلك شاشات التصنيف)
  const Recipe(
    id: 'r3',
    title: 'كيك الشوكولاتة الداكنة',
    category: 'Dessert',
    imageUrl: 'https://images.unsplash.com/photo-1578985545064-672ac2e7534f',
    ingredients: ['طحين', 'كاكاو', 'بيض', 'سكر'],
    steps: ['اخلط المكونات', 'اخبز في الفرن'],
    duration: 60,
  ),
  const Recipe(
    id: 'r4',
    title: 'سمك مشوي بالليمون والأعشاب',
    category: 'Main Dish',
    imageUrl: 'https://images.unsplash.com/photo-1581006852264-5a815a31a90c',
    ingredients: ['سمك فيليه', 'ليمون', 'أعشاب', 'زيت زيتون'],
    steps: ['تبّل السمك', 'اشويه حتى النضج'],
    duration: 35,
  ),
];
