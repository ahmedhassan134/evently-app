import 'package:evenly/core/utiles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utiles/size_config.dart';
import '../../../providers/language_provider.dart';
import '../../../providers/theme_provider.dart';

class CustomThemeRow extends StatefulWidget {
  CustomThemeRow({required this.text,required this.textOne,required this.textTwo});

  final String textOne;
  final String text;
  final String textTwo;

  @override
  State<CustomThemeRow> createState() => _CustomThemeRowState();
}

class _CustomThemeRowState extends State<CustomThemeRow> {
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
            themeProvider.changeAppTheme(
               ThemeMode.light
            );
            setState(() {

            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: SizeConfig.screenHeight * .02,
              horizontal: SizeConfig.screenHeight * .03,
            ),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.blueTwoColor,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(16),
              color: isClicked ? Color(0xff0E3A99) : Colors.transparent,
            ),
            child: Icon(Icons.sunny,color: isClicked?Colors.white:Colors.white,)
          ),
        ),
        InkWell(
          onTap: (){
            isClicked=!isClicked;
            themeProvider.changeAppTheme(
                ThemeMode.dark
            );
            setState(() {

            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: SizeConfig.screenHeight * .02,
              horizontal: SizeConfig.screenHeight * .03,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: !isClicked ? Color(0xff0E3A99) : AppColors.lightGreyColor,
            ),
            child: Icon(Icons.dark_mode,color: Colors.black),
          ),
        ),
      ],
    );
  }
}
