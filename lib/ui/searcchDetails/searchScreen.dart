import 'package:flutter/material.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/ui/categoryDetails/CategoryDetails.dart';
import 'package:news_app/ui/searcchDetails/searchDetails.dart';
import 'package:news_app/utils/app_text_styles.dart';

import '../../models/CategoryModel.dart';

class SearchScreen extends StatefulWidget {
   SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
   TextEditingController searchController = TextEditingController();
   String? searchKeyword;

  @override
  Widget build(BuildContext context) {
    CategoryModel? categoryModel = ModalRoute.of(context)?.settings.arguments as CategoryModel;
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body:SafeArea(
        child: Container(
          margin:EdgeInsets.symmetric(horizontal:width*0.02),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    icon:Icon(Icons.arrow_back_ios_new_outlined,color:Theme.of(context).indicatorColor,),
                    onPressed:(){
                      Navigator.pop(context);
                    },
                  ),
                  Expanded(
                    child: TextField(
                      controller:searchController,
                      decoration:InputDecoration(
                        enabledBorder:buildOutlineBorder(Theme.of(context).indicatorColor),
                        focusedBorder:buildOutlineBorder(Theme.of(context).indicatorColor),
                        hintText: AppLocalizations.of(context)!.search,
                        prefixIcon:Icon(Icons.search),
                        hintStyle:Theme.of(context).textTheme.labelLarge,


                      ),
                      style:Theme.of(context).textTheme.labelLarge,
                      onChanged:(value) {
                        setState(() {
                          searchKeyword = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height:height*0.02,),
              searchKeyword!=null && searchKeyword!.isNotEmpty?Searchdetails(Keyword: searchKeyword):
                  Expanded(child: CategoryDetails(categoryModel: categoryModel))


            
            ],
          ),
        ),
      ),
    );
  }

   OutlineInputBorder buildOutlineBorder(Color borderSideColor){
     return OutlineInputBorder(
         borderRadius:BorderRadius.circular(16),
         borderSide:BorderSide(
             color: borderSideColor,
             width:2
         )
     );
   }
}
