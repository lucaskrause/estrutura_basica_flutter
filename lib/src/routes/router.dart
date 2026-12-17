import 'package:estrutura_basica_flutter/src/routes/routing_constants.dart';
import 'package:estrutura_basica_flutter/src/screens/home/home_page.dart';
import 'package:estrutura_basica_flutter/src/screens/login/login_page.dart';
import 'package:estrutura_basica_flutter/src/screens/splash_page.dart';
import 'package:flutter/material.dart';

RouteFactory routes() {
  return (settings) {
    // Object? obj = settings.arguments;
    Widget screen;

    switch (settings.name) {
      case loginRoute:
        screen = const LoginPage();
        break;
      case homeRoute:
        screen = const HomePage(title: "Estrutura Basica");
        break;
      case splashRoute:
        screen = const SplashPage();
        break;
      default:
        screen = const LoginPage();
    }

    return MaterialPageRoute(builder: (BuildContext context) => screen);
  };
}