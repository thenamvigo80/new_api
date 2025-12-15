import 'package:dio/dio.dart';
import 'model/product.dart';

class API {
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    var response = await dio.get('https://fakestoreapi.com/products');

    List<Product> listProduct = [];

    if (response.statusCode == 200) {
      List data = response.data;
      listProduct = data.map((x) => Product.fromJson(x)).toList();
    } else {
      print('Loi roi');
    }

    return listProduct;
  }
}

var test_api = API();
