import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/api/api_constants.dart';
import 'package:news_app/api/endpoints.dart';
import 'package:news_app/model/news_response.dart';
import 'package:news_app/model/source_response.dart';

class ApiManager {
  // https://newsapi.org/v2/top-headlines/sources?apiKey=be60b54d15254b9ba38d24f0846c37bc
  static Future<SourceResponse> getResources() async {
    Uri url = Uri.https(ApiConstants.baseUrl, Endpoints.sourceApi, {
      'apiKey': ApiConstants.apiKey,
    });
    try {
      var response = await http.get(url);

      var responseBody = response.body;

      // json to string
      var json = jsonDecode(responseBody);
      //string to json
      return SourceResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  // https://newsapi.org/v2/everything?q=bitcoin&apiKey=be60b54d15254b9ba38d24f0846c37bc
  static Future<NewsResponse> getNews(String sourceId) async {
    Uri url = Uri.https(ApiConstants.baseUrl, Endpoints.newsApi, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
    });
    try {
      var response = await http.get(url);

      var responseBody = response.body;

      // json to string
      var json = jsonDecode(responseBody);
      //string to json
      return NewsResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}
