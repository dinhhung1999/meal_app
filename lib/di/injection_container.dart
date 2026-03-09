import 'package:get_it/get_it.dart';
import 'package:meal_app/core/network/api_client.dart';
import 'package:meal_app/features/meal/data/datasources/meal_remote_data_source.dart';
import 'package:meal_app/features/meal/data/repositories/meal_repository_impl.dart';
import 'package:meal_app/features/meal/domain/repositories/meal_repository.dart';
import 'package:meal_app/features/meal/domain/usecases/get_meals_use_case.dart';
import 'package:meal_app/features/meal/presentation/bloc/meal_bloc.dart';

final sl = GetIt.instance;

void setupDependencies() {
  // ── Core ──────────────────────────────────────
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  // ── Data Sources ──────────────────────────────
  sl.registerLazySingleton<MealRemoteDataSource>(
    () => MealRemoteDataSourceImpl(dio: sl<ApiClient>().dio),
  );

  // ── Repositories ──────────────────────────────
  sl.registerLazySingleton<MealRepository>(
    () => MealRepositoryImpl(remoteDataSource: sl()),
  );

  // ── Use Cases ─────────────────────────────────
  sl.registerLazySingleton(() => GetMealsUseCase(sl()));

  // ── BLoCs ─────────────────────────────────────
  sl.registerFactory(() => MealBloc(getMealsUseCase: sl()));
}
