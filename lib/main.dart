import 'package:flutter/material.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/provider/LangProvider.dart';
import 'package:news_app/provider/ThemeProvider.dart';
import 'package:news_app/ui/categoryDetails/CategoryDetails.dart';
import 'package:news_app/ui/homeScreen.dart';
import 'package:news_app/ui/news/extraDetailPage.dart';
import 'package:news_app/ui/searcchDetails/searchScreen.dart';
import 'package:news_app/utils/app_routes.dart';
import 'package:provider/provider.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => ThemeProvider(),),
      ChangeNotifierProvider(create: (context) => Langprovider(),)
    ],
    child:MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    var langProvider = Provider.of<Langprovider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute:AppRoutes.homeScreen,
      routes: {
        AppRoutes.homeScreen: (context) =>  HomeScreen(),
        AppRoutes.searchScreen: (context) =>  SearchScreen(),
        AppRoutes.extraDetails: (context) =>  Extradetailpage(),
      },
      locale:Locale(langProvider.appLang),
      supportedLocales:AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme:AppTheme.lightTheme,
      darkTheme:AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,
    );
  }
}
