import 'package:flutter/material.dart';

class CategoryTabs extends StatelessWidget {
  const CategoryTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = [
      'Recommend',
      'Cell Phone',
      'Car Products',
      'Department Store',
    ];

    return SizedBox(
      height: 50,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) {
          final selected = i == 1;

          return Column(
            children: [
              Text(
                tabs[i],
                style: TextStyle(
                  fontWeight: selected
                      ? FontWeight.bold
                      : FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              if (selected)
                Container(
                  width: 40,
                  height: 3,
                  color: Colors.orange,
                ),
            ],
          );
        },
        separatorBuilder: (_,_) => const SizedBox(width: 20),
        itemCount: tabs.length,
      ),
    );
  }
}