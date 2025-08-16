import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/provider/LangProvider.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_text_styles.dart';
import 'package:provider/provider.dart';

class Languagebottomsheet extends StatefulWidget {
  const Languagebottomsheet({super.key});

  @override
  State<Languagebottomsheet> createState() => _LanguagebottomsheetState();
}

class _LanguagebottomsheetState extends State<Languagebottomsheet> {
  @override
  Widget build(BuildContext context) {

    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var langProvider = Provider.of<Langprovider>(context);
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
             langProvider.changeLang('en');
           },
                       child:langProvider.appLang == 'en'
             ? getSelectedLanguage(AppLocalizations.of(context)!.english)
             : getUnselectedLanguage(AppLocalizations.of(context)!.english),
         ),
          SizedBox(height: height * 0.02,),
          InkWell(
            onTap:(){
              langProvider.changeLang('ar');
            },
            child:langProvider.appLang == 'ar'
              ? getSelectedLanguage(AppLocalizations.of(context)!.arabic)
              : getUnselectedLanguage(AppLocalizations.of(context)!.arabic),
          ),
        ],
      ),
    );
  }

  Widget getSelectedLanguage(String language){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(language,style:Theme.of(context).textTheme.labelSmall,),
        Icon(CupertinoIcons.check_mark,color:Theme.of(context).indicatorColor,),
      ],
    );
  }

  Widget getUnselectedLanguage(String language){
    return Text(language,style:Theme.of(context).textTheme.labelSmall,);
  }
}
