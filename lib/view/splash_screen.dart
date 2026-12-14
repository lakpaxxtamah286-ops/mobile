
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mobileapp/view/authentication/login_screen.dart';
import 'package:mobileapp/view/dashboard/dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    navigate();
  }

  Future<void> navigate() async {

    final SharedPreferences prefs =
    await SharedPreferences.getInstance();

    final String? userId = prefs.getString('userId');

    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    if (userId == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => DashboardScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Lottie.asset(
              "assets/animation/Shifting Cubes.json",
              width: 200,
              height: 200,
              fit: BoxFit.contain,
              repeat: true,

              errorBuilder: (context, error, stackTrace) {
                debugPrint("LOTTIE ERROR: $error");
                debugPrint("STACK TRACE: $stackTrace");

                return const Text(
                  "Animation failed to load",
                  style: TextStyle(color: Colors.red),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
