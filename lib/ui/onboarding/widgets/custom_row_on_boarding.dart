import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utiles/size_config.dart';
import '../../../providers/language_provider.dart';
import '../../../providers/theme_provider.dart';

class CustomRowOnBoarding extends StatefulWidget {
  CustomRowOnBoarding({required this.text,required this.textOne,required this.textTwo});

  final String textOne;
  final String text;
  final String textTwo;

  @override
  State<CustomRowOnBoarding> createState() => _CustomRowOnBoardingState();
}

class _CustomRowOnBoardingState extends State<CustomRowOnBoarding> {
  bool isClicked = true;


  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    LanguageProvider languageProvider=Provider.of<LanguageProvider>(context);
    SizeConfig.init(context);
    return Row(
      spacing: SizeConfig.screenWidth * .01,
      children: [
        Text(
          widget.text,
          style: themeProvider.isDark
              ? TextStyle(fontWeight: .w500, color: Colors.white, fontSize: 18)
              : TextStyle(
                  fontWeight: .w500,
                  color: Color(0xff0E3A99),
                  fontSize: 18,
                ),
        ),
        Spacer(),
        InkWell(
          onTap: (){
            isClicked=!isClicked;
            languageProvider.changeAppLanguage("en");
            setState(() {

            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: SizeConfig.screenHeight * .02,
              horizontal: SizeConfig.screenHeight * .02,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: isClicked ? Color(0xff0E3A99) : Colors.transparent,
            ),
            child: Text(
            widget.textOne,
              style: isClicked
                  ? TextStyle(
                fontSize: 14,
                fontWeight: .w600,
                color: Colors.white,
              )
                  : TextStyle(
                fontSize: 14,
                fontWeight: .w400,
                color: Color(0xff0E3A99),
              ),
            ),
          ),
        ),
        InkWell(
          onTap: (){
            isClicked=!isClicked;
            languageProvider.changeAppLanguage("ar");
            setState(() {

            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: SizeConfig.screenHeight * .02,
              horizontal: SizeConfig.screenHeight * .02,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: !isClicked ? Color(0xff0E3A99) : Colors.transparent,
            ),
            child: Text(
              widget.textTwo,
              style: !isClicked
                  ? TextStyle(
                fontSize: 14,
                fontWeight: .w600,
                color: Colors.white,
              )
                  : TextStyle(
                fontSize: 14,
                fontWeight: .w400,
                color: Color(0xff0E3A99),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
