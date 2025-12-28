import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Screens/BottomNavBar/bottomNavBar.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        PageTransition(
          type: PageTransitionType.fade,
          duration: const Duration(milliseconds: 900),
          child: BottomNavbar(selectedIndex: 0),
        ),
      );
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appWhiteContainer,
      body: Center(
        child: Image.asset('images/diamond.png', width: 150, height: 150),
      ),
    );
  }
}
