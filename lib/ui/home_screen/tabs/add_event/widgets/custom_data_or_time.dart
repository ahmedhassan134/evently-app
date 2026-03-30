import 'package:evenly/core/utiles/size_config.dart';
import 'package:evenly/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../l10n/app_localizations.dart';

class CustomDataOrTime extends StatelessWidget {
  CustomDataOrTime({
    super.key,
    required this.icon,
    required this.text,
    required this.onPressed,
    required this.dateOrTime
  });

  final IconData icon;
  final String text;
  final String dateOrTime;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    SizeConfig.init(context);
    return Row(
      spacing: SizeConfig.screenWidth * .03,
      children: [
        Icon(
          icon,
          color: themeProvider.isDark ? Color(0xff457AED) : Color(0xff0E3A99),
        ),
        Text(text, style: Theme.of(context).textTheme.headlineMedium),
        Spacer(),
        TextButton(
          onPressed: onPressed,
          child: Text(
            dateOrTime,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              decoration: TextDecoration.underline,
        color:themeProvider.isDark ? Color(0xff457AED) : Color(0xff0E3A99) ,
              decorationColor: themeProvider.isDark ? Color(0xff457AED) : Color(0xff0E3A99),
            ),
          ),
        ),
      ],
    );
  }
}
