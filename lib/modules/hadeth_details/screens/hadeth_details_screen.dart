import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/modules/layout/screens/hadeth_screens.dart';

class HadethDetailsScreen extends StatelessWidget {

  static const String routeName = "hadethDetails";
  const HadethDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HadethData hadethData = ModalRoute.of(context)!.settings.arguments as HadethData;
    return  Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.gold,
        surfaceTintColor: Colors.transparent,
        title: Text(hadethData.title),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(child: Image.asset("assets/images/left.png")),
                Expanded(
                  flex: 3,
                  child: Center(
                    child: Text(hadethData.title,style: TextStyle(
                        fontFamily: GoogleFonts.cairo().fontFamily,
                        color: AppColors.gold,
                        fontSize: 16,
                        fontWeight: FontWeight.w700
                    ),),
                  ),
                ),
                Expanded(child: Image.asset("assets/images/right.png"))

              ],
            ),
          ),
          SizedBox(height: 17,),
          Expanded(
            child: SingleChildScrollView(
              child: Text(hadethData.Body,textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                color: AppColors.gold,
                height: 2
              ),),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Image.asset("assets/images/qurann.png",height: 112,width: 430,fit: BoxFit.cover,color: AppColors.gold,),
            ],
          )
        ],
      ),
    );
  }
}
