import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/models/CategoryModel.dart';
import 'package:news_app/provider/LangProvider.dart';
import 'package:news_app/provider/ThemeProvider.dart';
import 'package:news_app/ui/CategoryFragment/CategoryFragemnt.dart';
import 'package:news_app/ui/categoryDetails/CategoryDetails.dart';
import 'package:news_app/ui/searcchDetails/searchScreen.dart';
import 'package:news_app/ui/widgets/AppDrawer.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_images.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:news_app/utils/app_routes.dart';
import 'package:news_app/utils/app_text_styles.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var langProvider = Provider.of<Langprovider>(context);
    var themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar:AppBar(
        title:Text(selectedCategory==null?AppLocalizations.of(context)!.home:selectedCategory!.name),
        centerTitle:true,
        actions:selectedCategory==null?[]: [
          IconButton(
            icon:Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SearchScreen(),
                  settings: RouteSettings(arguments: selectedCategory),
                ),
              );
            },
          ),
        ],
      ),
      drawer: AppDrawer(), // Using the reusable drawer
      body:selectedCategory==null?Categoryfragemnt(CategoryCallback:onCategorySelected,):CategoryDetails(categoryModel: selectedCategory!),
    );
  }

  CategoryModel? selectedCategory;

  void onCategorySelected(CategoryModel categoryModel) {
    selectedCategory = categoryModel;
    setState(() {

    });

  }
}
