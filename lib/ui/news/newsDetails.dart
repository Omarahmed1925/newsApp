import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/models/SourcesResponse.dart';
import 'package:news_app/models/newsResponse.dart';
import 'package:news_app/ui/news/widgets/NewsItem.dart';

class Newsdetails extends StatefulWidget {
  Sources sources;
   Newsdetails({super.key,required this.sources});

  @override
  State<Newsdetails> createState() => _NewsdetailsState();
}

class _NewsdetailsState extends State<Newsdetails> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return FutureBuilder<NewsResponse>(
        future: ApiManager.getAllNews(widget.sources.id??""),
        builder: (context, snapshot) {
          //loading
          if(snapshot.connectionState==ConnectionState.waiting){
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).indicatorColor,
              ),
            );
          }
          //error mn el server
          else if(snapshot.hasError){
            return Column(
              children: [
                Text("${snapshot.data?.message}",style:Theme.of(context).textTheme.headlineLarge,),
                ElevatedButton(
                    style:ElevatedButton.styleFrom(
                        backgroundColor:Theme.of(context).indicatorColor
                    ),
                    onPressed: (){
                      ApiManager.getAllNews(widget.sources.id??"");
                      setState(() {

                      });
                    },
                    child:Text(AppLocalizations.of(context)!.try_again,style:Theme.of(context).textTheme.labelMedium,))

              ],
            );
          }
          // server error w server success
          else if(snapshot.data?.status !="ok"){
            return Column(
              children: [
                Text("${snapshot.data?.message}",style:Theme.of(context).textTheme.headlineLarge,),
                ElevatedButton(
                    style:ElevatedButton.styleFrom(
                        backgroundColor:Theme.of(context).indicatorColor
                    ),
                    onPressed: (){
                      ApiManager.getAllNews(widget.sources.id??"");
                      setState(() {

                      });
                    },
                    child:Text(AppLocalizations.of(context)!.try_again,style:Theme.of(context).textTheme.labelMedium,))

              ],
            );
          }
          var newsList = snapshot.data?.articles ?? [];
          return Expanded(child:ListView.separated(
              itemBuilder: (context, index) {
                return Newsitem(news: newsList[index],index:index,);
              },
              separatorBuilder: (context, index) {
                return SizedBox(height:height*0.009,);
              },
              itemCount: newsList.length
          ));
        },
    );
  }
}
