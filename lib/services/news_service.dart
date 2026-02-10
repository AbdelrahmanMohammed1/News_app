import 'package:dio/dio.dart';
import 'package:news/models/article_model.dart';

class NewsService {
  final Dio _dio = Dio();
  final String _apiKey = '08067345680a4ab990ef0eb7d59060b8';
  final String _baseUrl = 'https://newsapi.org/v2';

  Future<List<Article>> getTopHeadlines() async {
    try {
      final response = await _dio.get(
        '$_baseUrl/top-headlines',
        queryParameters: {'country': 'us', 'apiKey': _apiKey},
      );

      if (response.statusCode == 200) {
        final List<dynamic> articlesJson = response.data['articles'];
        return articlesJson.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load top headlines');
      }
    } catch (e) {
      throw Exception('Error fetching top headlines: $e');
    }
  }

  Future<List<Article>> getNewsByCategory(String category) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/top-headlines',
        queryParameters: {
          'country': 'us',
          'category': category,
          'apiKey': _apiKey,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> articlesJson = response.data['articles'];
        return articlesJson.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load news for category $category');
      }
    } catch (e) {
      throw Exception('Error fetching news for category $category: $e');
    }
  }

  Future<List<Article>> getAllNews() async {
    try {
      final response = await _dio.get(
        '$_baseUrl/everything',
        queryParameters: {'q': 'general', 'apiKey': _apiKey},
      );

      if (response.statusCode == 200) {
        final List<dynamic> articlesJson = response.data['articles'];
        return articlesJson.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load all news');
      }
    } catch (e) {
      throw Exception('Error fetching all news: $e');
    }
  }
}
