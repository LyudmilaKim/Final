import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/dessert_provider.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DessertProvider>();
    final categories = provider.categories;
    if (categories.length <= 1) return const SizedBox.shrink();

    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          return ChoiceChip(
            label: Text(category),
            selected: provider.selectedCategory == category,
            onSelected: (_) =>
                context.read<DessertProvider>().selectCategory(category),
          );
        },
      ),
    );
  }
}