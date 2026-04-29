import 'package:evenly/core/utiles/app_colors.dart';
import 'package:evenly/core/utiles/app_routes.dart';
import 'package:evenly/core/utiles/models/page_view_model.dart';
import 'package:evenly/l10n/app_localizations.dart';
import 'package:evenly/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/utiles/size_config.dart';
import '../../core/widgets/elevated_button_widget.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  bool isClicked = false;
  late PageController pageController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    pageController.dispose();
  }

  int cIndex = 0;

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    SizeConfig.init(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: SizeConfig.screenHeight * .1,
          horizontal: SizeConfig.screenWidth * .04,
        ),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                onPageChanged: (value) {
                  cIndex = value;
                  setState(() {});
                },
                controller: pageController,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: .stretch,

                    spacing: SizeConfig.screenHeight * .02,
                    children: [
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          if (PageViewModel.pageList[index].perviouesIcon ==
                              true)
                            InkWell(
                              onTap: () {
                                pageController.previousPage(
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.easeIn,
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: SizeConfig.screenHeight * .01,
                                  horizontal: SizeConfig.screenWidth * .04,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_rounded,
                                  size: 24,
                                ),
                              ),
                            ),
                          Expanded(
                            child: Image.asset(
                              PageViewModel.pageList[index].imageTitleLight,
                            ),
                          ),
                          if (PageViewModel.pageList[index].nextIcon == true)
                            InkWell(
                              onTap: () {
                                pageController.nextPage(
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.easeIn,
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: SizeConfig.screenHeight * .01,
                                  horizontal: SizeConfig.screenWidth * .04,
                                ),

                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white,
                                ),
                                child: Icon(
                                  Icons.arrow_forward_ios_outlined,
                                  size: 24,
                                ),
                              ),
                            ),
                        ],
                      ),
                      Image.asset(
                        themeProvider.isDark
                            ? PageViewModel.pageList[index].darkImage!
                            : PageViewModel.pageList[index].lightImage!,
                        height: SizeConfig.screenHeight * .35,
                      ),
                      Text(
                        getLocalizedTitle(
                          context,
                          PageViewModel.pageList[index].title,
                        ),
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(fontWeight: .w600),
                        textAlign: .start,
                      ),

                      Expanded(
                        child: Text(
                          getLocalizedBody(
                            context,
                            PageViewModel.pageList[index].subTitle,
                          ),
                          style: Theme.of(context).textTheme.headlineLarge
                              ?.copyWith(fontSize: 16, fontWeight: .w400),
                          textAlign: .start,
                        ),
                      ),
                    ],
                  );
                },
                itemCount: PageViewModel.pageList.length,
              ),
            ),
            ElevatedButtonWidget(
              onPressed: () {
                pageController.nextPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );
                if (PageViewModel.pageList[cIndex].titleButton ==
                    "get_started") {
                  Navigator.of(
                    context,
                  ).pushReplacementNamed(AppRoutes.loginScreen);
                }
              },
              foregroundColor: Colors.white,
              backGroundColor: AppColors.blueTwoColor,
              child: Text(
                getLocalizedButton(
                  context,
                  PageViewModel.pageList[cIndex].titleButton,
                ),
                style: TextStyle(
                  fontWeight: .w500,
                  fontSize: 20,
                  color: AppColors.whiteColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getLocalizedTitle(BuildContext context, String key) {
    final loc = AppLocalizations.of(context)!;

    switch (key) {
      case "onboard_two_title":
        return loc.onboard_two_title;

      case "onboard_three_title":
        return loc.onboard_three_title;

      case "onboard_four_title":
        return loc.onboard_four_title;

      default:
        return "";
    }
  }

  String getLocalizedBody(BuildContext context, String key) {
    final loc = AppLocalizations.of(context)!;

    switch (key) {
      case "onboard_two_body":
        return loc.onboard_two_body;

      case "onboard_three_body":
        return loc.onboard_three_body;

      case "onboard_four_body":
        return loc.onboard_four_body;

      default:
        return "";
    }
  }

  String getLocalizedButton(BuildContext context, String key) {
    final loc = AppLocalizations.of(context)!;

    switch (key) {
      case "start":
        return loc.start;

      case "next":
        return loc.next;

      case "get_started":
        return loc.get_started;

      default:
        return "";
    }
  }
}
