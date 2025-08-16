import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/ui/categoryDetails/widgets/SourcesTab.dart';
import 'package:news_app/ui/news/widgets/NewsItem.dart';

import '../../api/api_constants.dart';
import '../../l10n/app_localizations.dart';
import '../../utils/app_text_styles.dart';

class Searchdetails extends StatefulWidget {
  String? Keyword;
   Searchdetails({super.key,required this.Keyword});

  @override
  State<Searchdetails> createState() => _SearchdetailsState();
}

class _SearchdetailsState extends State<Searchdetails> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return FutureBuilder(
        future:ApiManager.getNewsByKeyword(widget.Keyword!),
        builder: (context, snapshot) {
          //Loading
          if(snapshot.connectionState==ConnectionState.waiting){
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).indicatorColor,
              ),
            );
          }
          //Error
          else if(snapshot.hasError){
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }
          //error w success el server
          else if(snapshot.data?.status!='ok'){
            return Column(
              children: [
                Text("${snapshot.data?.message}",style:Theme.of(context).textTheme.headlineLarge,),
                ElevatedButton(
                    style:ElevatedButton.styleFrom(
                        backgroundColor:Theme.of(context).indicatorColor
                    ),
                    onPressed: (){
                      ApiManager.getNewsByKeyword(widget.Keyword?? '');
                      setState(() {

                      });
                    },
                    child:Text(AppLocalizations.of(context)!.try_again,style:Theme.of(context).textTheme.labelMedium,))

              ],
            );
          }
          //Success
          var newsList = snapshot.data?.articles?? [];
          
          if (newsList.isEmpty) {
            return Expanded(
              child: Center(
                child: Text(
                  'No news found for "${widget.Keyword}"',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return Expanded(
            child: Column(
              children: [
                Expanded(
                  child: ListView.separated(
                      itemBuilder: (context, index) {
                        return Newsitem(news: newsList[index],index:index,);
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: height * 0.02);
                      },
                      itemCount: newsList.length
                  ),
                ),
                Container(
                  padding:EdgeInsets.symmetric(horizontal:20),
                  height:100 ,
                  child: Row(
                    mainAxisAlignment:MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(onPressed: (){
                        if (ApiConstants.page > 1) {
                          ApiConstants.page--;
                          setState(() {});
                        }
                      }, icon:Icon(Icons.arrow_back_ios,color:Theme.of(context).indicatorColor,)

                      ),
                      Text("Page ${ApiConstants.page}",style:AppTextStyles.medium24black,),
                      IconButton(onPressed: (){
                        ApiConstants.page++;
                        setState(() {});
                      }, icon:Icon(Icons.arrow_forward_ios,color:Theme.of(context).indicatorColor,)),



                    ],
                  ),
                )
              ],

            ),
          );




        },
    );
  }
}
