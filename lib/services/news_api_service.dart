import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../models/articles.dart';

class NewsApiService {
  /// Replace with your actual NewsAPI key
  /// Get your API key from https://newsapi.org/
  static const String apiKey = 'YOUR_NEWSAPI_KEY_HERE';
  static const String baseUrl = 'https://newsapi.org/v2';

  static Future<List<Article>> fetchTopHeadlines() async {
    final url = Uri.parse('$baseUrl/top-headlines?country=us&apiKey=$apiKey');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List articlesJson = json.decode(response.body)['articles'];
      log(articlesJson.first.toString());
      return articlesJson.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load news');
    }
  }
}
