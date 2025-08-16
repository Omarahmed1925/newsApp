import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/CategoryModel.dart';
import 'package:news_app/provider/LangProvider.dart';
import 'package:news_app/provider/ThemeProvider.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_localizations.dart';
class Categoryitem extends StatelessWidget {
  CategoryModel categoryModel;
  int index ;
   Categoryitem({super.key,required this.categoryModel,required this.index});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themProvider = Provider.of<ThemeProvider>(context);
    var langProvider = Provider.of<Langprovider>(context);
    return Stack(
      alignment:index%2==0?Alignment.bottomRight:Alignment.bottomLeft,
      children: [
        ClipRRect(
          borderRadius:BorderRadiusGeometry.circular(16),
          child:Image.asset(categoryModel.imageUrl,width:double.infinity,fit:BoxFit.cover,),
        ),
        Container(
          padding: langProvider.isArabic() ? EdgeInsetsDirectional.only(
            start: index%2== 0 ? 0 : width * 0.04,
            end: index % 2 == 0 ? width * 0.04 : 0,
          ) : EdgeInsetsDirectional.only(
            start: index % 2 == 0 ? width * 0.04 : 0,
            end: index % 2 == 0 ? 0 : width * 0.04,
          ),
          margin: EdgeInsets.symmetric(
              horizontal: width * 0.04,
              vertical: height * 0.052
          ),
          width:width*0.4,

          decoration:BoxDecoration(
            borderRadius:BorderRadiusGeometry.circular(84),
            color:AppColors.greyColor
          ),
          child:Row(
            mainAxisAlignment:MainAxisAlignment.spaceBetween,
            textDirection:index%2==0?TextDirection.ltr:TextDirection.rtl,
            children: [
              Text(AppLocalizations.of(context)!.view_all,style:Theme.of(context).textTheme.titleLarge ,),
              CircleAvatar(
                radius:25,
                backgroundColor:Theme.of(context).primaryColor,
                child: Icon(
                  langProvider.isArabic()?index%2==0?Icons.arrow_back_ios_outlined:
                  Icons.arrow_forward_ios_outlined:index%2==0?Icons.arrow_forward_ios_outlined:
                  Icons.arrow_back_ios_outlined,
                  color: Theme.of(context).indicatorColor,
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
