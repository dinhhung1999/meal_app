import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/meal/presentation/bloc/meal_bloc.dart';
import 'features/meal/presentation/bloc/meal_event.dart';
import 'features/meal/presentation/pages/meal_list_screen.dart';
import 'di/injection_container.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const MealApp());
}

class MealApp extends StatelessWidget {
  const MealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: BlocProvider(
        create: (_) => sl<MealBloc>()..add(const GetMealsEvent()),
        child: const MealListScreen(),
      ),
    );
  }
}
