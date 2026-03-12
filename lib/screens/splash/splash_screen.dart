import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bloc_learn/utils/app_storage.dart';
import 'package:bloc_learn/screens/home/home_page.dart';
import 'package:bloc_learn/screens/authentication/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
    _navigateToNext();
  }

  void _navigateToNext() async {
    // Perform initialization while showing splash
    await AppStorage.init();
    final bool isLoggedIn = AppStorage.isLoggedIn();

    // Wait for animation to finish or at least a minimum duration
    await Future.delayed(const Duration(seconds: 2));

    if (isLoggedIn) {
      Get.off(() => const HomePage());
    } else {
      Get.off(() => const LoginScreen());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Image.asset(
            'assets/images/remove_bg.png',
            width: 200,
            height: 200,
          ),
        ),
      ),
    );
  }
}
