import 'package:dartz/dartz.dart';
import 'package:meal_app/core/errors/failures.dart';
import 'package:meal_app/features/meal/domain/entities/meal_entity.dart';
import 'package:meal_app/features/meal/domain/repositories/meal_repository.dart';

class GetMealsUseCase {
  final MealRepository repository;

  const GetMealsUseCase(this.repository);

  Future<Either<Failure, List<MealEntity>>> call() {
    return repository.getMeals();
  }
}
