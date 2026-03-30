import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utiles/app_assets.dart';
import '../../core/utiles/app_colors.dart';
import '../../core/utiles/size_config.dart';
import '../../core/utiles/validator.dart';
import '../../core/widgets/elevated_button_widget.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/theme_provider.dart';
import '../login/widgets/text_field.dart';
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();

    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider=Provider.of<ThemeProvider>(context);
    SizeConfig.init(context);
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: SizeConfig.screenWidth * .04,
              vertical:  SizeConfig.screenWidth * .04,
            ),
            child: Column(
              spacing: SizeConfig.screenHeight * .02,
              crossAxisAlignment: .start,
              children: [
                Image.asset(
                  themeProvider.isDark?  AppAssets.evenlyLogo:AppAssets.evently_light,
                  height: SizeConfig.screenHeight * .19,
                  width: double.infinity,
                ),
                Text(
                  AppLocalizations.of(context)!.create_your_account,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Form(
                  key: formKey,
                  child: Column(
                    spacing: SizeConfig.screenHeight * .02,
                    children: [
                      CustomTextFormField(

                        hintText:
                        AppLocalizations.of(context)!.enter_your_name,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        validator: AppValidator.validateName,
                        prefixIcon: Icon(Icons.person),
                      ),
                      CustomTextFormField(
                        controller: emailController,
                        hintText:
                        AppLocalizations.of(context)!.enter_your_email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: AppValidator.validateEmail,
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      CustomTextFormField(
                        controller: passwordController,
                        hintText:
                        AppLocalizations.of(context)!.enter_your_password,
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.done,
                        isPassword: true,
                        validator: AppValidator.validatePassword,
                        prefixIcon: Icon(Icons.lock),
                      ),
                      CustomTextFormField(
                        controller: confirmPasswordController,
                        hintText:
                        AppLocalizations.of(context)!.confirm_your_password,
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.done,
                        isPassword: true,
                        validator: AppValidator.validatePassword,
                        prefixIcon: Icon(Icons.lock),
                      ),
                    ],
                  ),
                ),

                ElevatedButton(
                  onPressed: () {

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blueThreeColor,
                    foregroundColor: AppColors.whiteColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(16),
                    ),
                    minimumSize: const Size.fromHeight(56),
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.sign_up,
                    style: TextStyle(fontSize: 16, fontWeight: .w400),
                  ),
                ),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(AppLocalizations.of(context)!.already_have_an_account,  style: Theme.of(context).textTheme.headlineLarge,),
                    TextButton(
                      onPressed: () {
                        // todo: navigator to forgetScreen
                      },
                      child: Text(AppLocalizations.of(context)!.login,style: TextStyle(
                          color: themeProvider.isDark?AppColors.blueThreeColor:Color(0xff457AED),
                          fontSize: 14,
                          fontWeight: .w600
                      ),),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Expanded(child: Divider(
                      endIndent: 16,
                      indent: 4,
                      thickness: 2,
                      color: themeProvider.isDark?AppColors.blueTwoColor:AppColors.lightGreyColor,
                    )),
                    Text(AppLocalizations.of(context)!.or,style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color:   themeProvider.isDark?AppColors.blueOneColor:AppColors.blueThreeColor,
                        fontSize: 16
                    ),),
                    Expanded(child: Divider(
                      endIndent: 2,
                      indent: 16,
                      thickness: 2,
                      color: themeProvider.isDark?AppColors.blueTwoColor:AppColors.lightGreyColor,
                    )),
                  ],
                ),
                ElevatedButtonWidget(
                  onPressed: () {},
                  backGroundColor: AppColors.whiteColor,
                  foregroundColor: AppColors.blueThreeColor,
                  child: Row(
                    spacing: SizeConfig.screenWidth*.04,
                    mainAxisAlignment: .center,
                    children: [
                      Image.asset(AppAssets.google),
                      Text(AppLocalizations.of(context)!.sign_up_with_google, style: TextStyle(
                          fontSize: 18,
                          fontWeight: .w500,
                          color: themeProvider.isDark?AppColors.blueOneColor:AppColors.blueThreeColor
                      ),),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
