import 'package:dio/dio.dart';
import '../model/article.dart';

class API {
  final String apiKey = "3dd22cbb46054d96a96269511cda9b4f"; // Thay bằng API key
  final String url =
      "https://newsapi.org/v2/top-headlines?country=us&apiKey=";

  Future<List<Article>> getAllArticles() async {
    var dio = Dio();
    var response = await dio.get(url + apiKey);

    List<Article> listArticle = [];

    if (response.statusCode == 200) {
      List data = response.data['articles'];
      listArticle = data.map((x) => Article.fromJson(x)).toList();
    } else {
      print('Lỗi khi lấy dữ liệu');
    }

    return listArticle;
  }
}

var test_api = API();
