import 'package:evenly/core/utiles/size_config.dart';
import 'package:evenly/core/utiles/text_style.dart';
import 'package:evenly/l10n/app_localizations.dart';
import 'package:evenly/providers/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShowBottomSheetWidget extends StatelessWidget {
  const ShowBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    LanguageProvider languageProvider=Provider.of<LanguageProvider>(context);
    SizeConfig.init(context);
    return Padding(
      padding: EdgeInsetsGeometry.all(SizeConfig.screenWidth * .06),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          IconButton(
            onPressed: (){
              languageProvider.changeAppLanguage("en");

            },
            icon:languageProvider.appLanguage=="en"?
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(AppLocalizations.of(context)!.english,style: AppTextStyle.bold20Black,),
                Icon(Icons.check,size: 35,)

              ],
            ):Text(AppLocalizations.of(context)!.english,style: AppTextStyle.bold20Black,),
          ),
          IconButton(
            onPressed: (){
              languageProvider.changeAppLanguage("ar");

            },
            icon:languageProvider.appLanguage=="ar"?
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(AppLocalizations.of(context)!.arabic,style: AppTextStyle.bold20Black,),
                Icon(Icons.check,size: 35,)

              ],
            ):Text(AppLocalizations.of(context)!.arabic,style: AppTextStyle.bold20Black,),
          ),
        ],
      ),
    );
  }
}
