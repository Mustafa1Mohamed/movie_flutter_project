import 'package:flutter/material.dart';
import 'package:movie_flutter_project/core/routes.dart';
import 'package:movie_flutter_project/presentation/screens/login/login_screen.dart';
import 'package:movie_flutter_project/presentation/screens/opening_screen/opening_screen.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        Routes.login: (context) => LoginScreen(),
      },
      debugShowCheckedModeBanner: false,
      home: OpeningScreen(),
    );
  }
}