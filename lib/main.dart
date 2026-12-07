import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart';

void main() => runApp(const BaeDatesApp());

class BaeDatesApp extends StatelessWidget {
  const BaeDatesApp({super.key});

  static const burgundy = Color(0xFF9F173A);
  static const cream = Color(0xFFFFFBF8);
  static const ivory = Color(0xFFFFF6F0);
  static const blush = Color(0xFFFBE8E8);
  static const rose = Color(0xFFC8556F);
  static const clay = Color(0xFFD59A75);
  static const gold = Color(0xFFE7B35B);
  static const ink = Color(0xFF2A1E1E);
  static const softInk = Color(0xFF8B7774);
  static const border = Color(0xFFF0DEDA);

  static const splashImage = 'assets/images/splash_couple_jerusalem.png';
  static const sarahImage = 'assets/images/sarah_profile.png';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bae Dates',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: burgundy,
          primary: burgundy,
          secondary: rose,
          surface: cream,
          onSurface: ink,
        ),
        textTheme: GoogleFonts.interTextTheme().apply(
          bodyColor: ink,
          displayColor: ink,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: border),
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: cream,
          foregroundColor: ink,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: GoogleFonts.inter(
            color: ink,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: cream,
          indicatorColor: blush,
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => GoogleFonts.roboto(
              fontSize: 11,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
              color:
                  states.contains(WidgetState.selected) ? burgundy : softInk,
            ),
          ),
          iconTheme: WidgetStateProperty.resolveWith(
            (states) => IconThemeData(
              color: states.contains(WidgetState.selected) ? burgundy : ink,
            ),
          ),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: Colors.white,
          selectedColor: blush,
          checkmarkColor: burgundy,
          side: const BorderSide(color: border),
          labelStyle:
              GoogleFonts.inter(color: ink, fontWeight: FontWeight.w600),
        ),
        segmentedButtonTheme: SegmentedButtonThemeData(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.selected)
                  ? burgundy
                  : Colors.white,
            ),
            foregroundColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.selected)
                  ? Colors.white
                  : burgundy,
            ),
            side: WidgetStateProperty.resolveWith(
              (_) => const BorderSide(color: border),
            ),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            textStyle: WidgetStateProperty.all(
              GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: burgundy,
            side: const BorderSide(color: border),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            textStyle: GoogleFonts.inter(fontWeight: FontWeight.w700),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: burgundy,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            textStyle: GoogleFonts.inter(fontWeight: FontWeight.w700),
            elevation: 0,
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.white,
          foregroundColor: burgundy,
          elevation: 1,
          shape: CircleBorder(),
        ),
        radioTheme: RadioThemeData(
          fillColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? burgundy
                : softInk,
          ),
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? burgundy
                : Colors.transparent,
          ),
          checkColor: WidgetStateProperty.all(Colors.white),
          side: const BorderSide(color: border),
        ),
        sliderTheme: const SliderThemeData(
          activeTrackColor: burgundy,
          inactiveTrackColor: blush,
          thumbColor: burgundy,
          overlayColor: Color(0x229F173A),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? burgundy
                : Colors.white,
          ),
          trackColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? blush
                : const Color(0xFFEAE0DC),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: burgundy, width: 1.4),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
