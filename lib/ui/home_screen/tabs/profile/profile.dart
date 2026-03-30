import 'package:evenly/core/utiles/size_config.dart';
import 'package:evenly/core/utiles/text_style.dart';
import 'package:evenly/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/utiles/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../favourite/widgets/showBottomSheetWidget.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  bool isTheme=false;
  @override
  void initState() {
themee();
    super.initState();
  }

  void themee()async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    isTheme = prefs.getBool('repeat')??false;
  }
  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    SizeConfig.init(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: SizeConfig.screenHeight * .1,
          horizontal: SizeConfig.screenHeight * .02,
        ),
        child: Column(
          spacing: SizeConfig.screenHeight * .01,
          children: [
            CircleAvatar(
              radius: SizeConfig.screenHeight * .08,
              backgroundImage: AssetImage("assets/images/route_logo.png"),
            ),
            Text(
              "John Safwat",
              style: themeProvider.themeApp == ThemeMode.light
                  ? Theme.of(context).textTheme.headlineSmall!
                  : Theme.of(context).textTheme.headlineSmall!,
            ),
            Text(
              "johnsafwat.route@gmail.com",
              style: AppTextStyle.regular14DarkGrey,
            ),
            profileItem(
              color: themeProvider.themeApp == ThemeMode.light
                  ? AppColors.whiteColor
                  : Colors.transparent,
              style: themeProvider.themeApp == ThemeMode.light
                  ? Theme.of(context).textTheme.headlineSmall!
                  : Theme.of(context).textTheme.headlineSmall!,
              text: AppLocalizations.of(context)!.darkMode,
              child: Switch(
                activeThumbColor: AppColors.whiteColor,
                activeTrackColor: AppColors.lightGreyColor,
                inactiveThumbColor:AppColors.whiteColor ,
                inactiveTrackColor:  AppColors.lightGreyColor,
                value: themeProvider.themeApp == ThemeMode.light,
                onChanged: (value){


                 themeProvider.changeAppTheme(
                   value?ThemeMode.light:ThemeMode.dark
                 );

                },
              ),
            ),
            profileItem(
              color: themeProvider.themeApp == ThemeMode.light
                  ? AppColors.whiteColor
                  : Colors.transparent,
              style: themeProvider.themeApp == ThemeMode.light
                  ? Theme.of(context).textTheme.headlineSmall!
                  : Theme.of(context).textTheme.headlineSmall!,
              text: AppLocalizations.of(context)!.language,
              child: IconButton(
                onPressed: () {
                  showBottomSheetMethod();
                },
                icon: Icon(Icons.arrow_forward_ios_outlined),
              ),
            ),
            profileItem(
              color: themeProvider.themeApp == ThemeMode.light
                  ? AppColors.whiteColor
                  : Colors.transparent,
              style: themeProvider.themeApp == ThemeMode.light
                  ? Theme.of(context).textTheme.headlineSmall!
                  : Theme.of(context).textTheme.headlineSmall!,
              text: AppLocalizations.of(context)!.logout,
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.logout, color: AppColors.redColor),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget profileItem({
    required String text,
    required Widget child,
    required TextStyle style,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.screenWidth * .04),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.darkGreyColor, width: 2),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(text, style: style),
        trailing: IconButton(
          onPressed: () {
            showBottomSheetMethod();
          },
          icon: child,
        ),
      ),
    );
  }

  void showBottomSheetMethod() {
    showModalBottomSheet(
      context: context,
      builder: (context) => ShowBottomSheetWidget(),
    );
  }
}
