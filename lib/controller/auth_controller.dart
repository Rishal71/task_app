
import 'package:flutter/material.dart';
import 'package:task_app/model/user_model.dart';
import 'package:task_app/service/auth_service.dart';


class AuthProvider extends ChangeNotifier{
  List<User> users=[];
  String? loggedUser;
  bool isLoading=false;

 

   Future<String?> login(String username, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      final user = await AuthService().login(username, password);
      // if (user != null) {
      //   loggedUser = user.email; // or store token if you prefer
      // }
      return user;
    } catch (e) {
      throw Exception('Failed in Login : $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}