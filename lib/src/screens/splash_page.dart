import 'dart:async';
import 'package:flutter/material.dart';
import 'package:estrutura_basica_flutter/src/routes/routing_constants.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _SplashState();
}

class _SplashState extends State<SplashPage> {
  proxPage() {
    Timer(const Duration(seconds: 3), () => Navigator.popAndPushNamed(context, loginRoute));
  }

  @override
  Widget build(BuildContext context) {
    proxPage();
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/img/logo.png",
              height: 50
            ),
            const SizedBox(height: 30),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}