import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_app/features/meal/presentation/bloc/meal_bloc.dart';
import 'package:meal_app/features/meal/presentation/bloc/meal_state.dart';
import 'package:meal_app/features/meal/presentation/widgets/error_state_widget.dart';
import 'package:meal_app/features/meal/presentation/widgets/meal_list_body_widget.dart';
import 'package:meal_app/features/meal/presentation/widgets/shimmer_loading_widget.dart';

class MealListScreen extends StatelessWidget {
  const MealListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<MealBloc, MealState>(
          builder: (context, state) {
            if (state is MealLoading || state is MealInitial) {
              return const ShimmerLoadingWidget();
            } else if (state is MealError) {
              return ErrorStateWidget(message: state.message);
            } else if (state is MealLoaded) {
              return MealListBodyWidget(meals: state.meals);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
