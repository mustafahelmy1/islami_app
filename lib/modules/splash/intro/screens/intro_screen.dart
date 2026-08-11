import 'package:flutter/material.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/modules/layout/screens/layout_screen.dart';

class IntroScreen extends StatefulWidget {
  static const String routeName = "Intro";

  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final List<Intro> intro = [
    Intro(
        img: "assets/images/intro_frist.png",
        title1: "Welcome To Islami",
        title2: "We Are Very Excited To Have You In Our Community"),
    Intro(
        img: "assets/images/intro_sec.png",
        title1: "Reading the Quran",
        title2: "Read, and your Lord is the Most Generous"),
    Intro(
        img: "assets/images/intro_third.png",
        title1: "Bearish",
        title2: "Praise the name of your Lord, the Most High"),
    Intro(
        img: "assets/images/intro_fourth.png",
        title1: "Holy Quran Radio",
        title2: "You can listen to the Holy Quran Radio through the application for free and easily"),
  ];

  void goNext() {
    if (currentIndex < intro.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
       Navigator.pushReplacementNamed(context, LayoutScreen.routeName);
    }
  }

  void goBack() {
    if (currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Center(
                child: Image.asset(
                  "assets/images/head_quran.png",
                  width: 291,
                )),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: intro.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = intro[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Image.asset(page.img),
                      ),
                      Text(
                        page.title1,
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 24,
                            color: AppColors.gold),
                      ),
                      const SizedBox(height: 39),
                      Text(
                        page.title2,
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                            color: AppColors.gold),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                },
              ),
            ),

            // Progress dots
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  intro.length,
                      (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: currentIndex == index ? 20 : 8,
                    decoration: BoxDecoration(
                      color: currentIndex == index
                          ? AppColors.gold
                          : Colors.white38,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ),

            Row(
              children: [
                InkWell(
                  onTap: goBack,
                  child: Text(
                    "Back",
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: AppColors.gold),
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: goNext,
                  child: Text(
                    "Next",
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: AppColors.gold),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

class Intro {
  String img;
  String title1;
  String title2;

  Intro({required this.img, required this.title1, required this.title2});
}