import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

import '../../../provider/ThemeProvider.dart';
import '../../../utils/app_colors.dart';

class Socialmediaitem extends StatelessWidget {
  const Socialmediaitem({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeprov=Provider.of<ThemeProvider>(context);

    return  Row(
      children: [
        Icon(Bootstrap.facebook,size:20,color:themeprov.isDarkMode()?AppColors.whiteColor:AppColors.blackColor,),
        SizedBox(width: width * 0.04,),
        Icon(Bootstrap.twitter_x,size:20,color:themeprov.isDarkMode()?AppColors.whiteColor:AppColors.blackColor,),
        SizedBox(width: width * 0.04,),
        Icon(FontAwesome.envelope,size:20,color:themeprov.isDarkMode()?AppColors.whiteColor:AppColors.blackColor,),
        SizedBox(width: width * 0.04,),
        Icon(Bootstrap.link_45deg,size:22,color:themeprov.isDarkMode()?AppColors.whiteColor:AppColors.blackColor,),
      ],
    );;
  }
}
