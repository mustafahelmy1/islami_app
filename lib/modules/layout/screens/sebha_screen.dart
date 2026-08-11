import 'package:flutter/material.dart';
import 'package:islami_app/core/theme/app_colors.dart';
class SebhaScreen extends StatefulWidget {
   SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
  int index=0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 430,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage("assets/images/bg_sebha.png"),opacity: 0.3,fit: BoxFit.cover),
      ),
      child: Column(
        children: [
          Image.asset("assets/images/head_quran.png",width: 291,),
          SizedBox(height: 16,),
          Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى ",style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 36,
            color: AppColors.white
          ),),
          Image.asset("assets/images/sebha_head.png",width: 145,alignment: Alignment.center,fit: BoxFit.cover,),
          InkWell(
            onTap: () {
              index++;
              setState(() {

              });
              if(index==31){
                index=0;

              }

            },
            child: Stack(
              children: [
                Image.asset("assets/images/sebha.png",width: 379,height: 381,),
                Positioned(
                  left: 112,
                  bottom: 171,
                  top: 134,
                  right: 111,
                  child: Text("سبحان الله",style: TextStyle(
                    color: AppColors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w700
                  ),),
                ),
                Positioned(
                  top: 209,
                  right: 167,
                  left: 167,
                  bottom: 96,
                  child: Text(index.toString(),style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),),
                )


              ],
            ),
          )
        ],
      ),
    );
  }
}
