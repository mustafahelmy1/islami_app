import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami_app/modules/layout/screens/layout_screen.dart';
import 'package:islami_app/modules/quran_details/screens/quran_details_screen.dart';
import 'package:islami_app/modules/splash/screens/splash_screen.dart';

import 'modules/hadeth_details/screens/hadeth_details_screen.dart';
import 'modules/splash/intro/screens/intro_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: GoogleFonts.tajawal().fontFamily
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName : (_)=> SplashScreen(),
        LayoutScreen.routeName : (_)=> LayoutScreen(),
        QuranDetailsScreen.RouteName : (_) => QuranDetailsScreen(),
        HadethDetailsScreen.routeName : (_) => HadethDetailsScreen(),
        IntroScreen.routeName : (_) => IntroScreen(),
      },
    );
  }
}
