import 'package:flutter/material.dart';
import 'package:smart_park/pages/welcome.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          /// --- Logo in the center ---
          Center(
            child: Image.asset(
              'assets/park.png',     // Put your splash image here
              width: 400,
              height: 400,
            ),
          ),

          /// --- Loading indicator at the bottom ---
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: const Center(
              child: CircularProgressIndicator(color: Color.fromARGB(255, 4, 63, 167)),
            ),
          ),
        ],
      ),
    );
  }
}
