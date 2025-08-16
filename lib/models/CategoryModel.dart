import 'package:flutter/cupertino.dart';
import 'package:news_app/provider/ThemeProvider.dart';
import 'package:news_app/utils/app_images.dart';
import 'package:provider/provider.dart';

import '../provider/ThemeProvider.dart';

class CategoryModel {
  String id;
  String name;
  String imageUrl;

  CategoryModel({required this.id, required this.name, required this.imageUrl});


  static List<CategoryModel> getCategoryList(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);

    return [
      CategoryModel(
        id: 'general',
        name: 'General',
        imageUrl: themeProvider.isDarkMode()
            ? Appimages.generalLight
            : Appimages.generalDark,
      ),
      CategoryModel(
        id: 'business',
        name: 'Business',
        imageUrl: themeProvider.isDarkMode()
            ? Appimages.businessLight
            : Appimages.businessDark,
      ),
      CategoryModel(
        id: 'sports',
        name: 'Sports',
        imageUrl: themeProvider.isDarkMode()
            ? Appimages.sportLight
            : Appimages.sportDark,
      ),
      CategoryModel(
        id: 'technology',
        name: 'Technology',
        imageUrl: themeProvider.isDarkMode()
            ? Appimages.technologyLight
            : Appimages.technologyDark,
      ),
      CategoryModel(
        id: 'entertainment',
        name: 'Entertainment',
        imageUrl: themeProvider.isDarkMode()
            ? Appimages.entertainmentLight
            : Appimages.entertainmentDark,
      ),
      CategoryModel(
        id: 'health',
        name: 'Health',
        imageUrl: themeProvider.isDarkMode()
            ? Appimages.healthLight
            : Appimages.healthDark,
      ),
      CategoryModel(
        id: 'science',
        name: 'Science',
        imageUrl: themeProvider.isDarkMode()
            ? Appimages.scienceLight
            : Appimages.scienceDark,
      ),
    ];
  }
}
