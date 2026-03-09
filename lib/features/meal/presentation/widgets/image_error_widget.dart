import 'package:flutter/material.dart';
import 'package:meal_app/core/theme/app_theme.dart';

class ImageErrorWidget extends StatelessWidget {
  const ImageErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceLight,
      child: const Icon(Icons.restaurant, color: AppColors.textHint),
    );
  }
}
