import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/api/api_constants.dart';
import 'package:news_app/api/api_endpts.dart';
import 'package:news_app/models/SourcesResponse.dart';
import 'package:news_app/models/newsResponse.dart';

import '../models/keywordResponse.dart';
class ApiManager{
  static Future<SourcesResponse?> getSourcecs(String catiD) async {
    Uri url = Uri.https(
        ApiConstants.baseUrl,
        ApiEndPoints.topHeadlines,
        {
          'apiKey': ApiConstants.apiKey,
          'category': catiD,
          'pageSize': ApiConstants.pageSize.toString(),
          'page': ApiConstants.page.toString()
        }
    );
    try {
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return SourcesResponse.fromJson(json);
      //SourcesResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      throw e;
    }
  }
  static Future<NewsResponse> getAllNews(String sourceId)async{
    Uri url = Uri.https(
        ApiConstants.baseUrl,
        ApiEndPoints.newsApi, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
      'pageSize': ApiConstants.pageSize.toString(),
      'page': ApiConstants.page.toString()
    }
    );
    try {
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NewsResponse.fromJson(json);
    } catch (e) {
      throw e;
    }
  }
  static Future<KeywordResponse> getNewsByKeyword(String keyword) async{
    Uri url=Uri.https(
      ApiConstants.baseUrl,
      ApiEndPoints.newsApi,{
        'apiKey': ApiConstants.apiKey,
        'q': keyword,
        'pageSize': ApiConstants.pageSize.toString(),
        'page': ApiConstants.page.toString()
      }
    );
    try{
      var response = await http.get(url);
      var responseBody = response.body;
      var json=jsonDecode(responseBody);
      return KeywordResponse.fromJson(json);
    }
    catch(e){
      throw e;
    }
  }
}