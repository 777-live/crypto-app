import 'package:animate_do/animate_do.dart';
import 'package:crypto_app/screens/crypto_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:crypto_app/colors/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3)).then((v) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => CryptoScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          SizedBox(height: 284),
          Padding(
            padding: const EdgeInsets.only(left: 67, right: 77),
            child: BounceInDown(child: Image.asset("assets/images/logo.png")),
          ),
          Spacer(),
          FadeIn(
            delay: Duration(seconds: 1),
            duration: Duration(seconds: 2),
            child: Text(
              "India's Highly Rated Cryptocurrency Exchange ",
              style: GoogleFonts.podkova(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.grey,
              ),
            ),
          ),
          SizedBox(height: kToolbarHeight),
        ],
      ),
    );
  }
}
