import 'package:twogeda/APIServices/api_config.dart';

class CommerceApiService {
  static const String path = '/commerce';
  final String baseUrl = ApiConfig.baseUrl;
  //  Future<List> getProducts(String token) async {
  //   List<Product> product = [];
  //   try {
  //     final productResponse = await dio.get(
  //       '$path/products',
  //       options: Options(
  //         headers: {
  //           'Authorization': 'Bearer $token',
  //         },
  //       ),
  //     );
  //     List productsList = productResponse.data;

  //     product = productsList.map((e) {
  //       return Product.fromJson(e);
  //     }).toList();

  //     return product;
  //   } on DioException catch (e, trace) {
  //     debugPrint(e.response?.data.runtimeType.toString());
  //     debugPrint(trace.toString());
  //     throw (error(e));
  //   } catch (e, trace) {
  //     debugPrint(e.toString());
  //     debugPrint(trace.toString());
  //     rethrow;
  //   }
  // }
}
