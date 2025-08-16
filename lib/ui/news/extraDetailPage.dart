import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app/models/newsResponse.dart';
import 'package:news_app/ui/news/widgets/ImageItem.dart';
import 'package:news_app/ui/news/widgets/socialMediaItem.dart';
import 'package:news_app/ui/widgets/AppDrawer.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_text_styles.dart';

class Extradetailpage extends StatelessWidget {
  const Extradetailpage({super.key});
  
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    News news = ModalRoute.of(context)!.settings.arguments as News;
    String? formattedDate=DateFormat('MMMM d, yyyy, h:mm a').
    format(DateTime.parse(news.publishedAt ?? ''));

    return Scaffold(
      appBar: AppBar(
        title: Text(news.source?.name??'', style: AppTextStyles.medium24black,),
        centerTitle: true,
        titleSpacing: -10,
      ),
      drawer: AppDrawer(), // Using the reusable drawer
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                news.title ?? '',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              SizedBox(height: height * 0.01,),
              Text(
                news.description ?? '',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              SizedBox(height: height * 0.02,),
              RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'By: ',
                    style: Theme.of(context).textTheme.labelLarge
                  ),
                  TextSpan(
                    text: "${news.author}\n" ?? 'Unknown',
                    style: AppTextStyles.medium14blue.copyWith(
                      decoration: TextDecoration.underline,
                      decorationColor:AppColors.BlueColor
                    ),
                  ),
                TextSpan(
                  text: formattedDate ?? 'Unknown',
                  style: Theme.of(context).textTheme.labelLarge
                )
                ],
              ),
            ),
              SizedBox(height: height*0.02,),
              Socialmediaitem(),
              SizedBox(height: height * 0.02,),
              Imageitem(news: news),
              SizedBox(height: height * 0.02,),
              Divider(
                color:AppColors.greyColor,
                thickness: 1.5,
              ),
              SizedBox(height: height * 0.02,),
              Text(
                news.content??'',
                style: Theme.of(context).textTheme.labelLarge,
              )
            ],
          ),
        ),
      )
    );
  }

}
