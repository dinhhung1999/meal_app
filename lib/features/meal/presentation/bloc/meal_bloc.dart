import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_app/features/meal/domain/usecases/get_meals_use_case.dart';
import 'meal_event.dart';
import 'meal_state.dart';

class MealBloc extends Bloc<MealEvent, MealState> {
  final GetMealsUseCase getMealsUseCase;

  MealBloc({required this.getMealsUseCase}) : super(const MealInitial()) {
    on<GetMealsEvent>(_onGetMeals);
  }

  Future<void> _onGetMeals(GetMealsEvent event, Emitter<MealState> emit) async {
    emit(const MealLoading());

    final result = await getMealsUseCase();

    result.fold(
      (failure) => emit(MealError(failure.message)),
      (meals) => emit(MealLoaded(meals)),
    );
  }
}
