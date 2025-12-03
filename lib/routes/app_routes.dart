import 'package:flutter/material.dart';
import '../view/login_page.dart';
import '../view/signup_page.dart';
import '../view/home_page.dart';

class AppRoutes {
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';

  static final Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginPage(),
    signup: (context) => const SignupPage(),
    home: (context) => const HomePage(),
  };
}
