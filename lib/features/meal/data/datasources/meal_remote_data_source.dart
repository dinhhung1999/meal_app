import 'dart:io';
import 'package:dio/dio.dart';
import 'package:meal_app/core/errors/exceptions.dart';
import 'package:meal_app/core/utils/constants.dart';
import 'package:meal_app/features/meal/data/models/meal_model.dart';


abstract class MealRemoteDataSource {
  Future<List<MealModel>> getMeals();
}

class MealRemoteDataSourceImpl implements MealRemoteDataSource {
  final Dio dio;

  const MealRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<MealModel>> getMeals() async {
    try {
      final response = await dio.get(
        ApiConstants.searchMeals,
        queryParameters: {'s': ''},
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        final mealsJson = data['meals'] as List<dynamic>?;

        if (mealsJson == null) return [];

        return mealsJson
            .map((json) => MealModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException(
          message: 'Lỗi lấy danh sách món ăn',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.error is SocketException) {
        throw const NetworkException(message: 'Không có kết nối mạng');
      }
      throw ServerException(
        message: e.message ?? 'Lỗi server',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
