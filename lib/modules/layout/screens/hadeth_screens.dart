import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/modules/hadeth_details/screens/hadeth_details_screen.dart';
class HadethScreens extends StatefulWidget {

  HadethScreens({super.key});

  @override
  State<HadethScreens> createState() => _HadethScreensState();
}

class _HadethScreensState extends State<HadethScreens> {
  List<HadethData> hadeth=[

  ];

  @override
  Widget build(BuildContext context) {
    if(hadeth.isEmpty){
      readFiles();
    }
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/hadeth_bg.jpg"),
          opacity: 0.3,
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Center(child: Image.asset("assets/images/head_quran.png",fit: BoxFit.cover,width: 289,)),
            SizedBox(height: 55,),
            Expanded(
              child: CarouselSlider(
                options: CarouselOptions(height: 618.0,
                  aspectRatio: 16/9,
                  viewportFraction: 0.8,
                  initialPage: 0,
                  enableInfiniteScroll: true,
                  reverse: false,
                  autoPlay: false,
                  autoPlayInterval: Duration(seconds: 3),
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                  autoPlayCurve: Curves.fastOutSlowIn,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.3,
                  scrollDirection: Axis.horizontal,),
                items: hadeth.map((hadethData) {
                  return Builder(
                    builder: (BuildContext context) {
                      return InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, HadethDetailsScreen.routeName,arguments: hadethData);
                        },
                        child: Container(
                          width: 314,
                          decoration: BoxDecoration(
                              color: AppColors.gold,
                              borderRadius: BorderRadius.circular(20)
                          ),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    Expanded(child: Image.asset("assets/images/left.png",color: AppColors.bgColor,)),
                                    Expanded(
                                      flex: 3,
                                      child: Center(
                                        child: FittedBox(
                                          child: Text(hadethData.title,style: TextStyle(
                                              fontFamily: GoogleFonts.cairo().fontFamily,
                                              color: AppColors.bgColor,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700
                                          ),),
                                        ),
                                      ),
                                    ),
                                    Expanded(child: Image.asset("assets/images/right.png",color: AppColors.bgColor,))
                                  ],
                                ),
                              ),
                              Center(child: Text(hadethData.Body,style:TextStyle(
                                fontSize: 16,fontWeight: FontWeight.w700,
                              ),textAlign: TextAlign.center,textDirection: TextDirection.ltr,)),
                              Spacer(),
                              Image.asset("assets/images/qurann.png",height: 112,width: 430,fit: BoxFit.cover,color: AppColors.bgColor,)
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 20,)
          ],
        ),
      ),
    );

  }
  void readFiles()async{
    for(int i = 1;i<=50;i++){
      String data =await rootBundle.loadString("assets/Hadeeth/h$i.txt");
      data = data.trim();
      List<String> HadethList = data.split("\n");
      hadeth.add(HadethData(title: HadethList[0].trim(), Body: HadethList[1].trim()));
    }
    setState(() {

    });

  }
}

class HadethData{
  String title;
  String Body;

  HadethData({required this.title,required this.Body});

}
