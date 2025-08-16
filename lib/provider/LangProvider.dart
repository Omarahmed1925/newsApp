import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Langprovider extends ChangeNotifier {
  String appLang = "en";
  void changeLang(String newLang) {
    if(appLang==newLang){
      return;
    }
    appLang = newLang;
    notifyListeners();
  }
  bool isArabic() {
    return appLang == "ar";
  }

}