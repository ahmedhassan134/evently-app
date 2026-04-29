import 'package:evenly/core/utiles/app_assets.dart';
import 'package:evenly/core/utiles/app_colors.dart';
import 'package:evenly/core/utiles/app_routes.dart';
import 'package:evenly/core/utiles/show_dialog_utils.dart';
import 'package:evenly/core/utiles/size_config.dart';
import 'package:evenly/core/widgets/elevated_button_widget.dart';
import 'package:evenly/l10n/app_localizations.dart';
import 'package:evenly/providers/theme_provider.dart';
import 'package:evenly/ui/login/widgets/text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utiles/validator.dart';
import '../home_screen/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    emailController = TextEditingController(text: "ahmed@gmail.com");

    passwordController = TextEditingController(text: "12345678");

    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider=Provider.of<ThemeProvider>(context);
    SizeConfig.init(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: SizeConfig.screenHeight * .02,
            horizontal: SizeConfig.screenWidth * .04,
          ),
          child: Column(
             spacing: SizeConfig.screenHeight * .01,
            crossAxisAlignment: .start,
            children: [
              Image.asset(
              themeProvider.isDark?  AppAssets.evenlyLogo:AppAssets.evently_light,
                height: SizeConfig.screenHeight * .19,
                width: double.infinity,
              ),
              Text(
                AppLocalizations.of(context)!.login_to_your_account,
                style: themeProvider.isDark?Theme.of(context).textTheme.headlineSmall:Theme.of(context).textTheme.headlineSmall,
              ),

              Form(
                key: formKey,
                child: Column(
                  spacing: SizeConfig.screenHeight * .02,
                  children: [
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
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: .end,
                children: [
                  TextButton(
                    onPressed: () {
                      // todo: navigator to forgetScreen
                      Navigator.of(context).pushNamed(AppRoutes.forgetPassword);
                    },
                    child: Text(
                      AppLocalizations.of(context)!.forget_password,

                      style: TextStyle(
                         color: themeProvider.isDark?AppColors.blueThreeColor:Color(0xff457AED),
                            fontSize:14,
                            fontWeight: .w600,
                            decoration: TextDecoration.underline,
                            decorationColor:themeProvider.isDark?AppColors.blueTwoColor:AppColors.blueOneColor,
                            decorationThickness: 2,


                      ),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blueThreeColor,
                  foregroundColor: AppColors.whiteColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(16),
                  ),
                  minimumSize:  Size.fromHeight(56),
                ),
                child: Text(
                  AppLocalizations.of(context)!.login,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: .w500,
                    fontSize: 20
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text(AppLocalizations.of(context)!.dont_have_your_account,
                  style: Theme.of(context).textTheme.headlineLarge,),
                  TextButton(
                    onPressed: () {
                      // todo: navigator to forgetScreen
                      Navigator.of(context).pushNamed(AppRoutes.registerScreen);
                    },
                    child: Text(AppLocalizations.of(context)!.sign_up,style: TextStyle(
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
                    Text(AppLocalizations.of(context)!.login_with_google,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: .w500,
                        color: themeProvider.isDark?AppColors.blueOneColor:AppColors.blueThreeColor
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
   void login()async{
     if (formKey.currentState!.validate()) {

ShowDialogUtils.showLoading(context: context);
       try {
         final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
           email: emailController.text,
           password: passwordController.text,
         );
         ShowDialogUtils.pop(context: context);

         Navigator.pushReplacementNamed(
           context,
           AppRoutes.homeScreen,
         );

       }

       on FirebaseAuthException catch (e) {





         if (e.code == 'invalid-credential') {
           ShowDialogUtils.pop(context: context);
           ShowDialogUtils.showError(context: context, errorMessage: "Email or password is incorrect");


         } else if (e.code == 'wrong-password') {
           ShowDialogUtils.pop(context: context);
           ShowDialogUtils.showError(context: context, errorMessage: "Wrong password provided for that user");


         } else if (e.code == 'invalid-email') {
           ShowDialogUtils.pop(context: context);
           ShowDialogUtils.showError(context: context, errorMessage: "Invalid email format");



         }


       }
       catch(e){
         ShowDialogUtils.pop(context: context);
         ShowDialogUtils.showError(context: context,errorMessage:e.toString());

       }

     }

   }
}
