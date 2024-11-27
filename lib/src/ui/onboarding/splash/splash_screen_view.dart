import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:taskit/src/router/route_paths.dart';

class SplashScreenView extends StatelessWidget {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () {
            context.go(RoutePath.landingPage);
          },
          child: Text('Landing Page'),
        ),
      ),
    );
  }
}
