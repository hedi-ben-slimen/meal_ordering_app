import 'package:flutter/material.dart';
import '../models/category.dart';
import '../data/dummy_data.dart';
import '../widgets/meal_card.dart';

class MealsScreen extends StatelessWidget {
  final Category category;

  const MealsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final categoryMeals = dummyMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(category.title)),
      body: ListView.builder(
        itemCount: categoryMeals.length,
        itemBuilder: (ctx, index) {
          return MealCard(meal: categoryMeals[index]);
        },
      ),
    );
  }
}
