import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';
import '../widgets/common.dart';
import 'register_screen.dart';
import 'discover_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(BaeDatesApp.splashImage, fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xEFFFFAF6),
                  Color(0xCCFFF6F0),
                  Color(0x33FFFFFF),
                  Color(0x99250E10),
                ],
                stops: [0, 0.42, 0.67, 1],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
              child: Column(
                children: [
                  const SizedBox(height: 14),
                  const FaithLogo(size: 88),
                  const SizedBox(height: 8),
                  Text(
                    'Bae Dates',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 44,
                      height: 0.95,
                      fontWeight: FontWeight.w700,
                      color: BaeDatesApp.burgundy,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: 'He is looking for his '),
                        TextSpan(
                            text: 'Shoshana.',
                            style: TextStyle(fontStyle: FontStyle.italic)),
                        TextSpan(text: '\nShe is praying for her '),
                        TextSpan(
                            text: 'Solomon.',
                            style: TextStyle(fontStyle: FontStyle.italic)),
                        TextSpan(
                            text:
                                '\n\nWe are just here to\nmake the introduction.'),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 15, height: 1.35, color: BaeDatesApp.ink),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Let faith lead your heart.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 17,
                      fontStyle: FontStyle.italic,
                      color: BaeDatesApp.burgundy,
                    ),
                  ),
                  const Spacer(),
                  PrimaryButton(
                    text: 'Create Account',
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RegisterScreen())),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const DiscoverScreen())),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white),
                      backgroundColor: Colors.black.withValues(alpha: 0.18),
                    ),
                    child: const Text('Log In'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
