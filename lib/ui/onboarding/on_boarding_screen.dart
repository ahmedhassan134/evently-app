import 'package:evenly/core/utiles/app_assets.dart';
import 'package:evenly/core/utiles/app_routes.dart';
import 'package:evenly/ui/onboarding/widgets/custom_row_on_boarding.dart';
import 'package:evenly/ui/onboarding/widgets/custom_theme_row.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utiles/app_colors.dart';
import '../../core/utiles/models/page_view_model.dart';
import '../../core/utiles/size_config.dart';
import '../../core/widgets/elevated_button_widget.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/theme_provider.dart';

class OnBoardScreen extends StatefulWidget {
  const OnBoardScreen({super.key});

  @override
  State<OnBoardScreen> createState() => _OnBoardScreenState();
}

class _OnBoardScreenState extends State<OnBoardScreen> {
  bool isClicked = false;

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    SizeConfig.init(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: SizeConfig.screenHeight * .1,
          horizontal: SizeConfig.screenWidth * .06,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .stretch,

            spacing: SizeConfig.screenHeight * .02,

            children: [
              Image.asset(
                themeProvider.isDark
                    ? AppAssets.evently_light
                    : AppAssets.evently_light,
              ),
              Image.asset(
                themeProvider.isDark
                    ? AppAssets.onBoardingDark1
                    : AppAssets.onBoardLight1,
              ),
              Text(
                AppLocalizations.of(context)!.onboard_one_title,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontWeight: .w600),
                textAlign: .start,
              ),
              Text(
                AppLocalizations.of(context)!.onboard_one_body,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontSize: 16,
                  fontWeight: .w400,
                ),
                textAlign: .start,
              ),
              CustomRowOnBoarding(
                text: AppLocalizations.of(context)!.language,

                textOne: AppLocalizations.of(context)!.english,
                textTwo: AppLocalizations.of(context)!.arabic,
              ),

              CustomThemeRow(
                text: AppLocalizations.of(context)!.theme,
                textOne: AppLocalizations.of(context)!.english,
                textTwo: AppLocalizations.of(context)!.arabic,
              ),

              ElevatedButtonWidget(
                onPressed: (){
                  Navigator.of(context).pushReplacementNamed(AppRoutes.onBoardingScreen);
                },
                foregroundColor: Colors.white,
                backGroundColor: AppColors.blueTwoColor,
                child: Text(AppLocalizations.of(context)!.start),
              )
            ],
          ),
        ),
      ),
    );
  }
}
