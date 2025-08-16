import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/models/newsResponse.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_routes.dart';
import 'package:news_app/utils/app_text_styles.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';

class Newsitem extends StatefulWidget {
  News news;
  int index;
  int sindex=-1;
  Newsitem({super.key, required this.news,required this.index});

  @override
  State<Newsitem> createState() => _NewsitemState();
}

class _NewsitemState extends State<Newsitem> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    String? timePublish = widget.news.publishedAt;
    DateTime FormtedTime = DateTime.parse(timePublish ?? "");
    return InkWell(
      onTap: () {

        widget.sindex == widget.index? widget.sindex=-1: widget.sindex = widget.index;

        setState(() {

        });

      },
      child: widget.sindex==widget.index? Container(
        margin: EdgeInsets.symmetric(
          horizontal: width * 0.02,
        ),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: Theme.of(context).indicatorColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Theme.of(context).indicatorColor,
              width: 2,
            )
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: widget.news.urlToImage ?? "",
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            SizedBox(height: height * 0.01,),
            Text(widget.news.title ?? "", style: Theme.of(context).textTheme.titleMedium,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text("By: ${widget.news.author ?? ""}", style: AppTextStyles.medium12grey,)),
                Text(timeago.format(FormtedTime), style: AppTextStyles.medium12grey,)
              ],
            ),
            ElevatedButton(
              onPressed: (){
                // Navigate to the news details page
                Navigator.pushNamed(context, AppRoutes.extraDetails, arguments: widget.news);
              },
              style:ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                minimumSize: Size(double.infinity, height * 0.04),
              ),
              child: Text(AppLocalizations.of(context)!.read_more, style:Theme.of(context).textTheme.labelLarge,),),
            ElevatedButton(
              onPressed: (){
                // Navigate to the news details page
                openArticle(widget.news.url?? "");
              },
              style:ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                minimumSize: Size(double.infinity, height * 0.04),
              ),
              child: Text(AppLocalizations.of(context)!.full_article, style:Theme.of(context).textTheme.labelLarge,),),
          ],
        ),
      ):Container(
        margin: EdgeInsets.symmetric(
          horizontal: width * 0.02,
        ),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Theme.of(context).indicatorColor,
              width: 2,
            )
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: widget.news.urlToImage ?? "",
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            SizedBox(height: height * 0.01,),
            Text(widget.news.title ?? "", style: Theme.of(context).textTheme.headlineMedium,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text("By: ${widget.news.author ?? ""}", style: AppTextStyles.medium12grey,)),
                Text(timeago.format(FormtedTime), style: AppTextStyles.medium12grey,)
              ],
            )
          ],
        ),
      ),
    );
  }
  Future<void> openArticle(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

}