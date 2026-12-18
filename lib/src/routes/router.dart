import 'package:estrutura_basica_flutter/src/routes/routing_constants.dart';
import 'package:estrutura_basica_flutter/src/screens/home/home_page.dart';
import 'package:estrutura_basica_flutter/src/screens/listing/city_list_page.dart';
import 'package:estrutura_basica_flutter/src/screens/listing/country_list_page.dart';
import 'package:estrutura_basica_flutter/src/screens/listing/state_list_page.dart';
import 'package:estrutura_basica_flutter/src/screens/login/login_page.dart';
import 'package:estrutura_basica_flutter/src/screens/splash_page.dart';
import 'package:flutter/material.dart';

RouteFactory routes() {
  return (settings) {
    // Object? obj = settings.arguments;
    Widget screen;

    switch (settings.name) {
      case splashRoute:
        screen = const SplashPage();
        break;
      case loginRoute:
        screen = const LoginPage();
        break;
      case homeRoute:
        screen = const HomePage();
        break;
      case countryRoute:
        screen = const CountryListScreen();
        break;
      case stateRoute:
        screen = const StateListScreen();
        break;
      case cityRoute:
        screen = const CityListScreen();
        break;
      default:
        screen = const LoginPage();
    }

    return MaterialPageRoute(builder: (BuildContext context) => screen);
  };
}