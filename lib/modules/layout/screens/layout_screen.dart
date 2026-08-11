import 'package:flutter/material.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/modules/layout/screens/hadeth_screens.dart';
import 'package:islami_app/modules/layout/screens/quran_screen.dart';
import 'package:islami_app/modules/layout/screens/radio_screen.dart';
import 'package:islami_app/modules/layout/screens/salaa_screen.dart';
import 'package:islami_app/modules/layout/screens/sebha_screen.dart';

class LayoutScreen extends StatefulWidget {
  static const String routeName = "/layout";
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int index = 0;
  List<Widget> screens =[
    QuranScreen(),
    HadethScreens(),
    SebhaScreen(),
    RadioScreen(),
    SalaaScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      backgroundColor: AppColors.bgColor,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          index = value;
          setState(() {

          });
        },
        currentIndex: index,
        backgroundColor: AppColors.gold,
        fixedColor: AppColors.white,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        selectedIconTheme: IconThemeData(color: AppColors.white),
        selectedLabelStyle: TextStyle(color: AppColors.white),
        items: [
          GetNavItem(label: "quran", image: "assets/icons/icn_quran.png"),
          GetNavItem(label: "hadeth", image: "assets/icons/icn_hadeth.png"),
          GetNavItem(label: "sebha", image: "assets/icons/icn_sebha.png"),
          GetNavItem(label: "radio", image: "assets/icons/icn_radio.png"),
          GetNavItem(label: "salaa", image: "assets/icons/icn_salaa.png"),

        ],
      ),
    );
  }

  BottomNavigationBarItem GetNavItem({required String label,required String image}){
    return BottomNavigationBarItem(
      icon: Image.asset(image, width: 32),
      label: label,
      activeIcon: Container(
        padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(66),
            color: AppColors.bgColor.withValues(alpha: 0.6)
        ),
        child: Image.asset(image, width: 32,color: AppColors.white,),
      ),
    );
  }
}
