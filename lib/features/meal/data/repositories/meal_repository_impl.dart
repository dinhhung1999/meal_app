import 'package:dartz/dartz.dart';
import 'package:meal_app/core/errors/exceptions.dart';
import 'package:meal_app/core/errors/failures.dart';
import 'package:meal_app/features/meal/data/datasources/meal_remote_data_source.dart';
import 'package:meal_app/features/meal/domain/entities/meal_entity.dart';
import 'package:meal_app/features/meal/domain/repositories/meal_repository.dart';

class MealRepositoryImpl implements MealRepository {
  final MealRemoteDataSource remoteDataSource;

  const MealRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<MealEntity>>> getMeals() async {
    try {
      final meals = await remoteDataSource.getMeals();
      return Right(meals);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
