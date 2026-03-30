
import 'package:evenly/core/utiles/app_assets.dart';
import 'package:flutter/material.dart';

class PageViewModel {
  final String imageTitleLight;
  final String imageTitleDatk;
  final bool? perviouesIcon;
  final bool? nextIcon;
  final String ?lightImage;
  final String ?darkImage;
  final String title;
  final String titleButton;

  final String subTitle;
  final bool? showTheme;
  final bool? showLanguage;

  PageViewModel({
    this.imageTitleDatk=AppAssets.evenlyLogo,
    this.imageTitleLight = AppAssets.evently_light,
    this.perviouesIcon,
    this.nextIcon,
     this.lightImage,
    this.darkImage,
    required this.title,
    required this.subTitle,
    this.showLanguage,
    this.showTheme,
    required this.titleButton
  });

  static List<PageViewModel> pageList = [

    PageViewModel(
      titleButton: "start",
      nextIcon: true,
      darkImage: AppAssets.onBoardingDark2,
      lightImage: AppAssets.onBoardLight2,
      title: "onboard_two_title",
      subTitle:"onboard_two_body"
    ),
    PageViewModel(
        titleButton: "next",
      nextIcon: true,
      perviouesIcon: true,
      darkImage: AppAssets.onBoardingDark3,
      lightImage: AppAssets.onBoardLight3,
      title: "onboard_three_title",
        subTitle:"onboard_three_body"
    ),
    PageViewModel(
        titleButton: "get_started",
      perviouesIcon: true,
      darkImage: AppAssets.onBoardingDark4,
      lightImage: AppAssets.onBoardLight4,
        title: "onboard_four_title",
        subTitle:"onboard_four_body"
    ),
  ];
}
