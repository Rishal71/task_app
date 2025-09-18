import 'package:dio/dio.dart';
import '../model/register_model.dart';

class RegisterService {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: "https://flutter-amr.noviindus.in/api/"),
  );

  Future<bool> registerPatient(RegisterRequest request, String token) async {
    try {
      final response = await _dio.post(
        "PatientList",
        data: request.toJson(),
        options: Options(headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        }),
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } on DioException catch (e) {
      print("Register error: ${e.response?.data ?? e.message}");
      return false;
    }
  }
}
