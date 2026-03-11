import 'package:e_commerce/views/onboarding_view.dart';
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 200), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return OnboardingView();
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1A1A1A),
      body: Column(
        children: [
          Stack(
            children: [
              SizedBox(
                child: Image.asset(
                  'assets/images/element.png',
                  fit: BoxFit.contain,
                ),
              ),
              Positioned(
                top: 350,
                left: 100,
                child: Image.asset('assets/images/logo.png'),
              ),
            ],
          ),

          SizedBox(height: 207),
          Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
