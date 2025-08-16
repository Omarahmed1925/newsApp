import 'package:flutter/material.dart';
import 'package:news_app/api/api_constants.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/models/CategoryModel.dart';
import 'package:news_app/models/SourcesResponse.dart';
import 'package:news_app/ui/categoryDetails/widgets/SourcesTab.dart';
import 'package:news_app/utils/app_text_styles.dart';
import 'package:news_app/utils/app_theme.dart';

class CategoryDetails extends StatefulWidget {
   CategoryDetails({super.key,required this.categoryModel});
   CategoryModel categoryModel;


   @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourcesResponse?>(
        future: ApiManager.getSourcecs(widget.categoryModel.id),
        // loading
        builder:(context, snapshot) {
          if(snapshot.connectionState==ConnectionState.waiting){
            return Center(child: CircularProgressIndicator(color:Theme.of(context).indicatorColor,));
          }
          //error
          else if(snapshot.hasError){
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          // server error w success
          else if(snapshot.data?.status!='ok'){
            return Column(
              children: [
                Text("${snapshot.data?.message}",style:Theme.of(context).textTheme.headlineLarge,),
                ElevatedButton(
                  style:ElevatedButton.styleFrom(
                    backgroundColor:Theme.of(context).indicatorColor
                  ),
                    onPressed: (){
                    ApiManager.getSourcecs(widget.categoryModel.id);
                    setState(() {

                    });
                    },
                    child:Text(AppLocalizations.of(context)!.try_again,style:Theme.of(context).textTheme.labelMedium,))

              ],
            );
          }
          //success
          var sourcesList=snapshot.data?.sources!??[];
          return Column(
            children: [
              Expanded(child: Sourcestab( sources:sourcesList,)),
              Container(
                padding:EdgeInsets.symmetric(horizontal:20),
                height:70 ,
                child: Row(
                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                  children: [
                   IconButton(onPressed: (){
                     if (ApiConstants.page > 1) {
                       ApiConstants.page--;
                       setState(() {});
                     }
                   }, icon:Icon(Icons.arrow_back_ios,color:Theme.of(context).indicatorColor,)
                   
                   ),
                    Text("Page ${ApiConstants.page}",style:Theme.of(context).textTheme.headlineMedium,),
                    IconButton(onPressed: (){
                      ApiConstants.page++;
                      setState(() {});
                    }, icon:Icon(Icons.arrow_forward_ios,color:Theme.of(context).indicatorColor,)),



                  ],
                ),
              )

            ],
          );

        },
    );
  }
}
