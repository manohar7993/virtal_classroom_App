// lib/screens/splash_screen.dart
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:virtual_classroom_app/screens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 130,
              height: 130,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 15,
                      offset: Offset(0, 8)),
                ],
              ),
              child:
                  const Icon(Icons.school, size: 80, color: Color(0xFF9B59B6)),
            ),
            const SizedBox(height: 24),
            RichText(
              text: const TextSpan(
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2),
                children: [
                  TextSpan(
                      text: 'Virtual',
                      style: TextStyle(color: Colors.redAccent)),
                  TextSpan(
                      text: 'Classroom',
                      style: TextStyle(color: Color(0xFF9B59B6))),
                  TextSpan(
                      text: ' App', style: TextStyle(color: Colors.black87)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Learn, Chat & Grow Together',
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                  fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(
                color: Color.fromARGB(255, 34, 80, 230), strokeWidth: 3),
          ],
        ),
      ),
    );
  }
}
