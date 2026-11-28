import 'package:flutter/material.dart';

class ExploreCategoriesSection extends StatelessWidget {
  const ExploreCategoriesSection({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF426B50);
    return SizedBox(
      height: 43,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 9),
        itemBuilder: (context, index) {
          final category = categories[index];
          final selected = category == selectedCategory;
          return ChoiceChip(
            label: Text(category),
            selected: selected,
            showCheckmark: false,
            onSelected: (_) => onSelected(category),
            selectedColor: green,
            backgroundColor: Colors.white,
            side: BorderSide.none,
            labelStyle: TextStyle(
              color: selected ? Colors.white : const Color(0xFF47534A),
              fontWeight: FontWeight.w600,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 11),
          );
        },
      ),
    );
  }
}
