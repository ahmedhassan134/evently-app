import 'package:evenly/core/utiles/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utiles/app_colors.dart';
import '../../core/utiles/size_config.dart';
import '../../core/utiles/text_style.dart';
import '../../core/widgets/elevated_button_widget.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/theme_provider.dart';
class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    SizeConfig.init(context);
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(
            vertical: SizeConfig.screenHeight * .04,
            horizontal: SizeConfig.screenWidth * .04,
          ),
          child: Column(
            crossAxisAlignment: .start,
            spacing: SizeConfig.screenHeight * .02,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.only(
                        top: SizeConfig.screenHeight * .02,
                        bottom: SizeConfig.screenHeight * .02,
                        left: SizeConfig.screenWidth * .03,
                        right: SizeConfig.screenWidth * .01,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadiusGeometry.circular(16),
                        color: Colors.transparent,
                        border: Border.all(
                          color: themeProvider.isDark
                              ? AppColors.blueTwoColor
                              : AppColors.lightGreyColor,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: themeProvider.isDark
                            ? AppColors.whiteColor
                            : AppColors.blackColor,
                        size: 24,
                      ),
                    ),
                  ),
                  SizedBox(width: SizeConfig.screenWidth * .25),

                  Text(
                    AppLocalizations.of(context)!.forgetPassword,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
                child: Image.asset(
                  themeProvider.isDark
                      ? AppAssets.forget_password_dark
                      : AppAssets.forget_password_light,
                ),
              ),
              SizedBox(height: SizeConfig.screenHeight*.02,),
              ElevatedButtonWidget(
                onPressed: () {},
                backGroundColor: themeProvider.isDark?Color(0xff457AED):Color(0xff0E3A99),
                foregroundColor: Colors.white,
                child: Text(
                  AppLocalizations.of(context)!.reset_password,
                  style:AppTextStyle.semi20Weight,
                ),
              ),


            ],
          ),
        ),
      ),
    );
  }
}
