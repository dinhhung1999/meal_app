import 'package:flutter/material.dart';
import 'package:meal_app/core/theme/app_theme.dart';

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.no_meals, size: 64, color: AppColors.textHint),
          const SizedBox(height: 16),
          Text(
            'Không có món ăn',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}
