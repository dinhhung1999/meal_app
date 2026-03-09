import 'package:equatable/equatable.dart';

abstract class MealEvent extends Equatable {
  const MealEvent();

  @override
  List<Object?> get props => [];
}

class GetMealsEvent extends MealEvent {
  const GetMealsEvent();
}
