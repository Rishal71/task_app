import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_app/controller/auth_controller.dart';
import 'package:task_app/controller/patient_controller.dart';
import 'package:task_app/controller/register_controller.dart';
import 'package:task_app/feature/loginPage/login_page.dart';
import 'package:task_app/feature/register/view/register_page.dart';


void main(){
  runApp(
     MultiProvider(providers: 
      [
        ChangeNotifierProvider(create: (context)=>AuthProvider()),
        ChangeNotifierProvider(create: (context)=>PatientsProvider()  ),
        ChangeNotifierProvider(create: (context)=>RegisterController())
    
       
      ],
      child:  MyApp(),)
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegisterPage(),
    );
  }
}