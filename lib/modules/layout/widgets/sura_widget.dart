import 'package:flutter/material.dart';
import 'package:islami_app/modules/quran_details/screens/quran_details_screen.dart';

import '../../../core/theme/app_colors.dart';

class SuraWidget extends StatelessWidget {
  const SuraWidget({
    super.key,
    required this.suraModel
  });

  final SuraModel suraModel;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, QuranDetailsScreen.RouteName,arguments: suraModel);
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset("assets/icons/suraNumber_circle.png"),
                Text(suraModel.suraNumber,style: TextStyle(
                    color: AppColors.white,fontWeight: FontWeight.bold,fontSize: 20
                ),),
              ],
            ),
            SizedBox(width: 24,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(suraModel.suraEn,style: TextStyle(
                      fontWeight: FontWeight.w700,fontSize: 20,color: AppColors.white
                  ),),
                  SizedBox(height: 4,),
                  Text("${suraModel.AyaNumber} verses",style: TextStyle(
                      color: AppColors.white,fontSize: 14,fontWeight: FontWeight.w700
                  ),)
                ],
              ),
            ),
            Text(suraModel.suraAr,style: TextStyle(
                fontWeight: FontWeight.w700,fontSize: 20,color: AppColors.white
            ),)
          ],
        ),
      ),
    );
  }
}

class SuraModel{
  String suraEn;
  String suraAr;
  String AyaNumber;
  String suraNumber;

  SuraModel({required this.suraEn, required this.suraAr, required this.AyaNumber, required this.suraNumber});

}