import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/provider/LangProvider.dart';
import 'package:news_app/provider/ThemeProvider.dart';
import 'package:news_app/ui/news/widgets/LanguageBottomSheet.dart';
import 'package:news_app/ui/news/widgets/ThemeBottomSheet.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_images.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:news_app/utils/app_routes.dart';
import 'package:news_app/utils/app_text_styles.dart';
import 'package:provider/provider.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var langProvider = Provider.of<Langprovider>(context);
    var themeProvider = Provider.of<ThemeProvider>(context);

    return Drawer(
      backgroundColor: AppColors.blackColor,
      child: Column(
        children: [
          Container(
            height: 170,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
            ),
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Appimages.DrawerPic),
                  fit: BoxFit.cover,
                ),
              ),
            )
          ),
          SizedBox(height: height * 0.018,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.040),
            child: Column(
              children: [
                InkWell(
                  onTap: () {
                    onDrawerClick(context);
                  },
                  child: Row(
                    children: [
                      Icon(Icons.home_outlined, color: AppColors.whiteColor, size: 35,),
                      SizedBox(width: width * 0.02,),
                      Text(AppLocalizations.of(context)!.go_to_home, style: AppTextStyles.bold20white,),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.028,),
                Divider(
                  color: AppColors.whiteColor,
                  thickness: 1.5,
                ),
                SizedBox(height: height * 0.028,),
                Row(
                  children: [
                    Icon(FontAwesomeIcons.brush, color: AppColors.whiteColor, size: 30,),
                    SizedBox(width: width * 0.02,),
                    Text(AppLocalizations.of(context)!.theme, style: AppTextStyles.bold20white,)
                  ],
                ),
                SizedBox(height: height * 0.028,),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.01),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.greyColor,
                      width: 2,
                    ),
                  ),
                  child: InkWell(
                    onTap: () {
                      showThemeBottomSheet(context);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(themeProvider.isDarkMode() ? AppLocalizations.of(context)!.dark_theme : AppLocalizations.of(context)!.light_theme, style: AppTextStyles.bold20white,),
                        Icon(Icons.arrow_drop_down_sharp, color: AppColors.whiteColor, size: 35,)
                      ],
                    ),
                  ),
                ),
                SizedBox(height: height * 0.019,),
                Divider(
                  color: AppColors.whiteColor,
                  thickness: 1.5,
                ),
                SizedBox(height: height * 0.019,),
                Row(
                  children: [
                    Icon(FontAwesomeIcons.earth, color: AppColors.whiteColor, size: 30,),
                    SizedBox(width: width * 0.02,),
                    Text(AppLocalizations.of(context)!.language, style: AppTextStyles.bold20white,)
                  ],
                ),
                SizedBox(height: height * 0.028,),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.01),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.greyColor,
                      width: 2,
                    ),
                  ),
                  child: InkWell(
                    onTap: () {
                      showLangBottomSheet(context);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(langProvider.appLang == "en" ? AppLocalizations.of(context)!.english : AppLocalizations.of(context)!.arabic,
                          style: AppTextStyles.bold20white,),
                        Icon(Icons.arrow_drop_down_sharp, color: AppColors.whiteColor, size: 35,)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  void onDrawerClick(BuildContext context) {
    Navigator.pop(context);
    Navigator.pushReplacementNamed(context, AppRoutes.homeScreen);
  }

  Future showLangBottomSheet(BuildContext context) {
    return showModalBottomSheet(context: context, builder: (context) => Languagebottomsheet(),);
  }

  Future showThemeBottomSheet(BuildContext context) {
    return showModalBottomSheet(context: context, builder: (context) => ThemeBottomSheet(),);
  }
}
