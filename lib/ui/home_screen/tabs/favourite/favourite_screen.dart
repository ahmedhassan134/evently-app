import 'package:evenly/ui/home_screen/tabs/favourite/widgets/showBottomSheetWidget.dart';
import 'package:evenly/ui/home_screen/tabs/favourite/widgets/show_drop_down_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utiles/app_colors.dart';
import '../../../../core/utiles/size_config.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../providers/language_provider.dart';
import '../../../login/widgets/text_field.dart';
import '../../widgets/show_item_tab.dart';
class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  Widget build(BuildContext context) {
    LanguageProvider languageProvider=Provider.of<LanguageProvider>(context);
    SizeConfig.init(context);
    return SafeArea(
      child: Scaffold(

        body: Padding(
          padding: EdgeInsets.symmetric(
            vertical: SizeConfig.screenHeight * .04,
            horizontal: SizeConfig.screenWidth * .04,
          ),
          child: Column(
            spacing: SizeConfig.screenHeight*.02,

            children: [
              CustomTextFormField(
                hintText: AppLocalizations.of(context)!.search_for_event,
                isPassword: false,
                suffixIcon: Icon(Icons.search,size: 24,color: Theme.of(context).cardColor,),
              ),
              Expanded(
                  child: ListView.separated(
                      itemBuilder: (context, index) {

                        return ShowItemTab();
                      },
                      separatorBuilder: (context, index) => Divider(),
                      itemCount: 20)),


            ],
          ),
        ),
      ),
    );
  }

}
