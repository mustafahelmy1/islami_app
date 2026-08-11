import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/modules/layout/widgets/sura_widget.dart';
class QuranDetailsScreen extends StatefulWidget {
  static const String RouteName = "/quranDetails";
  const QuranDetailsScreen({super.key});

  @override
  State<QuranDetailsScreen> createState() => _QuranDetailsScreenState();
}

class _QuranDetailsScreenState extends State<QuranDetailsScreen> {
  List<String> suraList =[];

  @override
  Widget build(BuildContext context) {
    SuraModel suraModel = ModalRoute.of(context)!.settings.arguments as SuraModel;
    if(suraList.isEmpty){
      readFiles(suraModel.suraNumber);
    }
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: Text(suraModel.suraEn),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.gold,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              Expanded(child: Image.asset("assets/images/left.png")),
              Expanded(
                flex: 3,
                child: Center(
                  child: Text(suraModel.suraAr,style: TextStyle(
                    fontFamily: GoogleFonts.cairo().fontFamily,
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700
                  ),),
                ),
              ),
              Expanded(child: Image.asset("assets/images/right.png"))

            ],
          ),
          // Expanded(
          //   child: ListView.builder(
          //     itemCount: suraList.length,
          //     itemBuilder: (context, index) {
          //     return Container(
          //       padding: EdgeInsets.symmetric(horizontal: 18,vertical: 16),
          //       margin: EdgeInsets.all(4),
          //       decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(16),
          //         border: Border.all(color: AppColors.gold),
          //
          //       ),
          //       child: Center(
          //         child: Text("${suraList[index]}(${index + 1})",
          //           textAlign: TextAlign.center,
          //           textDirection: TextDirection.rtl,
          //           style: TextStyle(
          //             fontFamily: GoogleFonts.amiriQuran().fontFamily,
          //           fontSize: 20,
          //           color: AppColors.gold,
          //         ),),
          //       ),
          //     );
          //   },),
          // )
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text.rich(TextSpan(
                  style: TextStyle(
                    height: 2.5,
                    color: AppColors.gold,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    fontFamily: GoogleFonts.amiriQuran().fontFamily
                  ),
                  children: suraList.map((e) {
                    int index = suraList.indexOf(e);
                    return TextSpan(
                      text: e + "(${index+1})  "
                    );
                  },).toList(),
                ),
                  textDirection: TextDirection.rtl,
                ),
              ),
            ),
          ),
          Image.asset("assets/images/qurann.png",height: 112,width: 430,fit: BoxFit.cover,)
        ],
      ),
    );
  }

  void readFiles(String suraNumber)async{
    String sura = await rootBundle.loadString("assets/suras/$suraNumber.txt");
    sura = sura.trim();
    suraList = sura.split("\n");
    setState(() {
      
    });

  }
}
