import 'package:flutter/material.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_text_styles.dart';

class AppTheme{
 static final ThemeData lightTheme=ThemeData(
   primaryColor:AppColors.whiteColor,
   indicatorColor:AppColors.blackColor,
   tabBarTheme:TabBarThemeData(
     indicatorColor:AppColors.blackColor
   ),
    scaffoldBackgroundColor:AppColors.whiteColor,
    appBarTheme:AppBarTheme(
      backgroundColor:AppColors.whiteColor,
      iconTheme:IconThemeData(
        color:AppColors.blackColor
      ),
      titleTextStyle:TextStyle(
        color:AppColors.blackColor,
        fontSize:20,
        fontWeight:FontWeight.bold
      )
  ),
   textTheme:TextTheme(
     headlineLarge:AppTextStyles.medium20black,
     headlineMedium: AppTextStyles.bold16black,
     headlineSmall: AppTextStyles.medium16black,
     labelLarge: AppTextStyles.medium14black,
     labelMedium: AppTextStyles.medium16white,
     labelSmall: AppTextStyles.bold20black,
     titleLarge:AppTextStyles.medium24black,
     titleMedium: AppTextStyles.medium24white,
    titleSmall: AppTextStyles.bold24black

   ),
   bottomSheetTheme: BottomSheetThemeData(
     backgroundColor:AppColors.whiteColor
   )
 );
 static final ThemeData darkTheme=ThemeData(
     primaryColor:AppColors.blackColor,
     indicatorColor:AppColors.whiteColor,

     tabBarTheme:TabBarThemeData(
         indicatorColor:AppColors.whiteColor
     ),
     scaffoldBackgroundColor:AppColors.blackColor,
     appBarTheme:AppBarTheme(
         backgroundColor:AppColors.blackColor,
         iconTheme:IconThemeData(
             color:AppColors.whiteColor
         ),
         titleTextStyle:TextStyle(
             color:AppColors.whiteColor,
             fontSize:20,
             fontWeight:FontWeight.bold
         )
     ),
     textTheme: TextTheme(
         headlineLarge: AppTextStyles.medium20white,
         headlineMedium: AppTextStyles.bold16white,
         headlineSmall: AppTextStyles.medium16white,
         labelLarge: AppTextStyles.medium14white,
         labelMedium: AppTextStyles.medium16black,
         labelSmall: AppTextStyles.bold20white,
         titleLarge: AppTextStyles.medium24white,
       titleMedium:AppTextStyles.medium24black,
         titleSmall: AppTextStyles.bold24white




     ),
     bottomSheetTheme: BottomSheetThemeData(
         backgroundColor:AppColors.blackColor
     )
  );
}