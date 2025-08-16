import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/models/CategoryModel.dart';
import 'package:news_app/ui/CategoryFragment/widgets/CategoryItem.dart';
import 'CategoryFragemnt.dart';
typedef onCategoryCallback = void Function(CategoryModel categoryModel);
class Categoryfragemnt extends StatelessWidget {

   Categoryfragemnt({super.key,required this.CategoryCallback});
   List<CategoryModel> categories=[];
   onCategoryCallback CategoryCallback;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    categories=CategoryModel.getCategoryList(context);
    return Padding(
      padding:EdgeInsets.symmetric(horizontal:width*0.040),
      child: Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children: [
          Text(
         AppLocalizations.of(context)!.good_morning,
            style:Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(height:height*0.02,),
          Expanded(
              child: ListView.separated(
                  itemBuilder: (context, index) =>
                      InkWell
                        (
                        onTap:(){
                          CategoryCallback(categories[index]);
                        },
                        child: Categoryitem(
                        categoryModel: categories[index], index: index,)),
                  separatorBuilder: (context, index) =>
                      SizedBox(height: height * 0.02,),
                  itemCount: categories.length
              )
          ),

        ],
      ),
    );
  }
}
