import 'dart:convert';
import 'package:http/http.dart' as http;

class Article{

  final String title;
  final String? description;
  final String? urlToImage;

  Article({
    required this.title, this.description, this.urlToImage
  });

  factory Article.fromJson(Map<String, dynamic> json){
    return Article(
      title: json['title'],
      description: json['description'],
      urlToImage: json['urlToImage']
      );
  }
}


class ApiService {
  static const _apiKey = 'a34a3c517f174ee7accaec99727457e4';
  static const _baseUrl =
      'https://newsapi.org/v2/everything?q=tesla&language=en&sortBy=publishedAt&apiKey=$_apiKey';

  Future<List<Article>> fetchArticles() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articles = data['articles'];
      return articles.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat data: ${response.statusCode}');
    }
  }
}
