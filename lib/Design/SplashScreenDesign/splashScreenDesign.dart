import 'package:diamondapp/Constant/colors.dart';
import 'package:diamondapp/Design/BottomNavigationBar/bottomNavigationBarPage.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class SplashScreenDesign extends StatefulWidget {
  const SplashScreenDesign({super.key});

  @override
  State<SplashScreenDesign> createState() => _SplashScreenDesignState();
}

class _SplashScreenDesignState extends State<SplashScreenDesign> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        PageTransition(
          type: PageTransitionType.fade,
          duration: const Duration(milliseconds: 900),
          child: BottomNavigationBarPage(selectedIndex: 0),
        ),
      );
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appWhiteContainer,
      body: Center(
        child: Image.asset(
          'images/diamond.png',
          width: 150,
          height: 150,
        ),
      ),
    );
  }
}
