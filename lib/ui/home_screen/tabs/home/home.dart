import 'package:easy_localization/easy_localization.dart';
import 'package:evenly/core/utiles/app_colors.dart';
import 'package:evenly/core/utiles/firebase/firebase_utils.dart';
import 'package:evenly/core/utiles/models/event.dart';
import 'package:evenly/core/utiles/size_config.dart';
import 'package:evenly/core/utiles/text_style.dart';
import 'package:evenly/l10n/app_localizations.dart';
import 'package:evenly/providers/event_provider.dart';
import 'package:evenly/providers/language_provider.dart';
import 'package:evenly/providers/theme_provider.dart';
import 'package:evenly/ui/home_screen/widgets/show_item_tab.dart';
import 'package:evenly/ui/home_screen/widgets/tab_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}


class _HomeState extends State<Home> {
  int cIndex = 0;
late EventProvider eventProvider;
  @override
  void initState() {
    super.initState(); // Required as the first line
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // It is safe to use context here
     eventProvider.getData();
    });

  }
  @override

  Widget build(BuildContext context) {

    List<String> eventNameList = [
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birth_day,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
    ];

    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    LanguageProvider languageProvider = Provider.of<LanguageProvider>(context);
    eventProvider=Provider.of<EventProvider>(context);
    SizeConfig.init(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: SizeConfig.screenHeight * .06,
          horizontal: SizeConfig.screenWidth * .06,
        ),


        child: DefaultTabController(
              length: eventNameList.length,
              child: Column(
                children: [
                  Row(
                    spacing: SizeConfig.screenWidth * .02,
                    children: [
                      Column(
                        spacing: SizeConfig.screenHeight * .01,
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.welcome_back,
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          Text(
                            "Ahmed Hassan",
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      Spacer(),
                      Icon(
                        themeProvider.isDark
                            ? Icons.dark_mode_outlined
                            : Icons.light_mode_outlined,
                        color: Theme.of(context).cardColor,
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: SizeConfig.screenHeight * .01,
                          horizontal: SizeConfig.screenWidth * .02,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Theme.of(context).cardColor,
                        ),
                        child: Text(
                          languageProvider.appLanguage.toUpperCase(),
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  TabBar(
                    tabs: eventNameList
                        .map(
                          (e) => TabItem(
                            eventName: e,
                            isSelected: cIndex == eventNameList.indexOf(e),
                            selectedColor: Theme.of(context).cardColor,
                            unSelectedColor: Colors.transparent,
                            borderUnSelectedColor: themeProvider.isDark
                                ? Color(0xff001440)
                                : Colors.transparent,
                            borderSelectedColor: themeProvider.isDark
                                ? AppColors.blueTwoColor
                                : Colors.transparent,
                            selectTextStyle: AppTextStyle.semi16White,
                            unSelectTextStyle: Theme.of(
                              context,
                            ).textTheme.headlineMedium,
                          ),
                        )
                        .toList(),
                    isScrollable: true,
                    dividerColor: Colors.transparent,
                    indicatorColor: Colors.transparent,
                    tabAlignment: TabAlignment.start,
                    onTap: (value) {
                      cIndex = value;
                      setState(() {});
                    },
                  ),
                  Expanded(
                      child: ListView.separated(
                      itemBuilder: (context, index) {

                        return ShowItemTab(
                          event: eventProvider.evenList[index],

                        );
                      },
                      separatorBuilder: (context, index) => Divider(),
                      itemCount: eventProvider.evenList.length)),
                ],
              ),
            ),

      ),
    );
  }


}
