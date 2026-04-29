import 'package:easy_localization/easy_localization.dart';
import 'package:evenly/core/utiles/app_assets.dart';
import 'package:evenly/core/utiles/models/event.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/utiles/size_config.dart';
import '../../../providers/language_provider.dart';
import '../../../providers/theme_provider.dart';

class ShowItemTab extends StatelessWidget {
   ShowItemTab({required this.event});
Event event;
  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    LanguageProvider languageProvider = Provider.of<LanguageProvider>(context);
    SizeConfig.init(context);
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.screenHeight * .01,
        horizontal: SizeConfig.screenWidth * .02,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(
            event.eventImage
          ),
        ),
      ),
      child: Column(
        spacing: SizeConfig.screenHeight*.08,
        crossAxisAlignment: .start,
        mainAxisAlignment: .spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              vertical: SizeConfig.screenHeight * .02,
              horizontal: SizeConfig.screenWidth * .04,
            ),
            decoration:BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: themeProvider.isDark?Color(0xff000F30):Color(0xffF0F0F0)
            ),
            child: Text(DateFormat("dd MMM").format(event.eventDate),style: TextStyle(
              color: Theme.of(context).cardColor,
              fontWeight: .w600,
              fontSize: 16

            ),),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              // vertical: SizeConfig.screenHeight * .01,
              horizontal: SizeConfig.screenWidth * .04,
            ),
            decoration:BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: themeProvider.isDark?Color(0xff000F30):Color(0xffF0F0F0)
            ),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Expanded(child: Text(event.title,style: Theme.of(context).textTheme.bodyLarge,)),
                IconButton(onPressed: (){}, icon: Icon(Icons.favorite_border))
              ],
            ),
          ),
        ],
      ),
    );
  }
}
