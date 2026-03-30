import 'package:flutter/material.dart';

import '../../../core/utiles/size_config.dart';

class TabItem extends StatelessWidget {
  TabItem({
    required this.eventName,
    required this.borderUnSelectedColor,
    required this.borderSelectedColor,
    required this.isSelected,
    required this.unSelectedColor,
    required this.selectedColor,
    required this.selectTextStyle,
    required this.unSelectTextStyle
  });

  final bool isSelected;
  final Color selectedColor;
  final Color unSelectedColor;
  final Color borderSelectedColor;
  final Color borderUnSelectedColor;
  final String eventName;
  final TextStyle selectTextStyle;
  final TextStyle? unSelectTextStyle;



  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.screenHeight * .01,
        horizontal: SizeConfig.screenWidth * .04,
      ),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isSelected ? selectedColor : unSelectedColor,
        border: Border.all(
          color: isSelected ? borderSelectedColor : borderUnSelectedColor,
          width: 2
        ),
      ),
      child: Text(eventName, style: isSelected?selectTextStyle:unSelectTextStyle),
    );
  }
}
