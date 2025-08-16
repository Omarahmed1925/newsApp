import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/newsResponse.dart';
import 'package:news_app/provider/ThemeProvider.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_text_styles.dart';
import 'package:provider/provider.dart';
import 'dart:math';

class Imageitem extends StatelessWidget {
  News news;
   Imageitem({super.key,required this.news});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeprov=Provider.of<ThemeProvider>(context);
    
    // Simple random duration
    final random = Random();
    int minutes = random.nextInt(5) + 1; // 1-5 minutes
    int seconds = random.nextInt(60); // 0-59 seconds
    String duration = "${minutes}:${seconds.toString().padLeft(2, '0')}";
    
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: news.urlToImage ?? "",
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            Icon(
              Icons.play_circle_fill,
              size: 90,
              color: themeprov.isDarkMode()?AppColors.whiteColor:AppColors.blackColor,
            ),
            Positioned(
                bottom: 10,
                left:10,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: themeprov.isDarkMode()?AppColors.whiteColor:AppColors.blackColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child:Text(duration, style:Theme.of(context).textTheme.labelMedium,),
                )
            )
          ],
        ),
        Text(
          news.title ?? "",
         style:Theme.of(context).textTheme.labelLarge,
        ),
      ],
    );
  }
}
