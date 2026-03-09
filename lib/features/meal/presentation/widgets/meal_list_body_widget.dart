import 'package:flutter/material.dart';
import 'package:meal_app/core/theme/app_theme.dart';
import 'package:meal_app/features/meal/domain/entities/meal_entity.dart';
import 'package:meal_app/features/meal/presentation/pages/meal_detail_screen.dart';
import 'package:meal_app/features/meal/presentation/widgets/empty_widget.dart';
import 'package:meal_app/features/meal/presentation/widgets/featured_meal_card.dart';
import 'package:meal_app/features/meal/presentation/widgets/meal_grid_item.dart';

class MealListBodyWidget extends StatelessWidget {
  const MealListBodyWidget({super.key, required this.meals});
  final List<MealEntity> meals;
  @override
  Widget build(BuildContext context) {
    if (meals.isEmpty) {
      return const EmptyWidget();
    }

    final featuredMeal = meals.first;
    final gridMeals = meals.length > 1 ? meals.sublist(1) : <MealEntity>[];

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.restaurant_menu,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Danh sách món ăn',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(
                          '${meals.length} sẵn sàng để phục vụ',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: FeaturedMealCard(
            meal: featuredMeal,
            onTap: () => _navigateToDetail(context, featuredMeal),
          ),
        ),

        if (gridMeals.isNotEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Text(
                'Danh sách món ăn',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),

        if (gridMeals.isNotEmpty)
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final meal = gridMeals[index];
                return MealGridItem(
                  meal: meal,
                  onTap: () => _navigateToDetail(context, meal),
                );
              }, childCount: gridMeals.length),
            ),
          ),

        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  void _navigateToDetail(BuildContext context, MealEntity meal) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => MealDetailScreen(meal: meal)));
  }
}
