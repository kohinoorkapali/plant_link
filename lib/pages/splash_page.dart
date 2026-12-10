import 'package:flutter/material.dart';
import 'package:plant_link/pages/onboarding_page.dart';


class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

    void initState(){
      super.initState();
      _goToOnboarding();
    }
    Future<void> _goToOnboarding() async{
      await Future.delayed(Duration(seconds: 3));
      if(!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: Duration(milliseconds: 500),
          pageBuilder: (_, __, ___) => OnboardingPage(),
          transitionsBuilder: (_, animation, __, child)=>
          FadeTransition(opacity: animation, child: child,)
        )
      );
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/images/plant_link_logo.png',
          width: 220,
        ),
      ),
    );
  }
}