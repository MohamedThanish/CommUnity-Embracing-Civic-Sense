import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart'; // AnimeLoginScreen irukkura file

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const AnimeLoginScreen(), // ✅ CORRECT CLASS
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black, // Anime black theme
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🛡 Shield Logo
            DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.fromBorderSide(
                  BorderSide(color: Colors.white, width: 3),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Icon(
                  Icons.shield_rounded,
                  size: 100,
                  color: Colors.white,
                ),
              ),
            ),

            SizedBox(height: 30),

            Text(
              "CommUnity",
              style: TextStyle(
                color: Colors.white,
                fontSize: 35,
                fontWeight: FontWeight.w900,
                letterSpacing: 5,
              ),
            ),

            SizedBox(height: 10),

            Text(
              "EMBRACING CIVICSENSE",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
