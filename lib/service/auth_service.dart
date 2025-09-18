import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_app/const/api_constant/api_constant.dart';

class AuthService {
  late Dio dio;

  AuthService() {
    dio = Dio(BaseOptions(
      baseUrl: ApiConstant.baseUrl,
      headers: {
        'Content-Type': 'multipart/form-data', // form-data type
      },
    ));
  }

  Future<String?> login(String username, String password) async {
    try {
      final formData = FormData.fromMap({
        'username': username,
        'password': password,
      });

      final response = await dio.post(
        '/Login',
        data: formData,
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final accessToken = data['token'];

        if (accessToken != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', accessToken);
        }
  
        log(accessToken.toString());
        return accessToken;
      }
    } catch (e) {
      print("Login error: $e");
    }
    return null;
  }
}
