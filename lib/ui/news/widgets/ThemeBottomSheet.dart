import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/provider/LangProvider.dart';
import 'package:news_app/provider/ThemeProvider.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_text_styles.dart';
import 'package:provider/provider.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var langProvider = Provider.of<Langprovider>(context);
    var themeProvider = Provider.of<ThemeProvider>(context);
    return Container(
      padding:EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.02,
      ),
      child:Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children: [
         InkWell(
           onTap:(){
              themeProvider.changeTheme(ThemeMode.light);
           },
           child: themeProvider.appTheme == ThemeMode.light
               ? getSelectedtheme(AppLocalizations.of(context)!.light_theme)
             : getUnselectedTheme(AppLocalizations.of(context)!.light_theme),
         ),
          SizedBox(height: height * 0.02,),
          InkWell(
            onTap:(){
              themeProvider.changeTheme(ThemeMode.dark);
            },
            child: themeProvider.appTheme == ThemeMode.dark
              ? getSelectedtheme(AppLocalizations.of(context)!.dark_theme)
              : getUnselectedTheme(AppLocalizations.of(context)!.dark_theme),
          ),
        ],
      ),
    );
  }

  Widget getSelectedtheme(String theme){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(theme,style:Theme.of(context).textTheme.labelSmall,),
        Icon(CupertinoIcons.check_mark,color:Theme.of(context).indicatorColor,),
      ],
    );
  }

  Widget getUnselectedTheme(String theme){
    return Text(theme,style:Theme.of(context).textTheme.labelSmall,);
  }
}
