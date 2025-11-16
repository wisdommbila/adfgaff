import 'package:api/configs/configs.dart';
import 'package:api/models/commerce/categories/categories.dart';
import 'package:api/models/commerce/order/order.dart';
import 'package:api/models/commerce/orderitem/orderitem.dart';
import 'package:api/models/commerce/product/product.dart';
import 'package:api/models/commerce/productplan/productplan.dart';
import 'package:api/models/commerce/promote_product/promote_product.dart';
import 'package:api/models/commerce/stores/stores.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../exceptions/custom_exception.dart';
import '../models/commerce/cart/cart.dart';
import '../models/commerce/checkout/checkout.dart';
import '../models/commerce/rating/rating.dart';

class CommerceCalls {
  static const String path = '/commerce';

  String commerceError = '';

//--------------------- Cart -----------------------------------------//

  Future<Response> getCarts(String token) async {
    commerceError = '';
    // List cart = [];

    try {
      final cartResponse = await dio.get('$path/cart/',
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));

      final cartList = cartResponse;

      return cartList;
    } on DioException catch (e, trace) {
      commerceError = e.message!;
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      commerceError = e.toString();
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  /// data{
  ///int product; "product"
  ///int quantity; "quantity"
  ///}
  Future postCart(String token, data) async {
    commerceError = '';
    try {
      final postCartResponse = await dio.post('$path/cart/',
          data: data,
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));
      print("Postcart $postCartResponse");
      // Cart cart = Cart.fromJson(postCartResponse.data);
      return postCartResponse;
    } on DioException catch (e, trace) {
      commerceError = e.message!;
      print(e.message);
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      commerceError = e.toString();
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<void> clearCart(String token) async {
    try {
      final postCartResponse = await dio.delete('$path/cart/',
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future getCartbyId(String token, int id) async {
    try {
      final cartResponse = await dio.get('$path/cart/$id',
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));
      // Cart cart = Cart.fromJson(cartResponse.data);
      return cartResponse;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  /// data{
  ///int product; "product"
  ///int quantity; "quantity"
  ///}
  Future putCart(String token, int id, Map<String, dynamic> data) async {
    try {
      final cartResponse = await dio.put(
        '$path/cart/$id',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      // Cart cart = Cart.fromJson(cartResponse.data);
      return cartResponse;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  /// data{
  ///int product; "product"
  ///int quantity; "quantity"
  ///}
  Future patchCart(String token, int id, Map<String, dynamic> data) async {
    try {
      final cartResponse = await dio.patch(
        '$path/cart/$id',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      // Cart cart = Cart.fromJson(cartResponse.data);
      return cartResponse;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<void> removeCart(
    String token,
    int id,
  ) async {
    try {
      final postCartResponse = await dio.delete('$path/cart/$id',
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

//--------------------- Cartegories -----------------------------------------//

  Future<List<Categories>> getCartegories(String token) async {
    List<Categories> cartegories = [];
    try {
      final cartegoriesResponse = await dio.get(
        '$path/products/all',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      List cartegoriesList = cartegoriesResponse.data;

      cartegories = cartegoriesList.map((e) {
        return Categories.fromJson(e);
      }).toList();

      return cartegories;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future postcartegory(String token, Map<String, dynamic> data) async {
    try {
      final postCartResponse = await dio.post('$path/categories/',
          data: data,
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));
      Categories cartegory = Categories.fromJson(postCartResponse.data);
      return cartegory;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Categories> getCartegorybyId(String token, int id) async {
    try {
      final cartegoriesResponse = await dio.get('$path/categories/$id',
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));
      Categories cartegories = Categories.fromJson(cartegoriesResponse.data);
      return cartegories;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Categories> putCartegorybyId(
      String token, int id, String name, String description) async {
    try {
      final cartegoriesResponse = await dio.get('$path/categories/$id',
          data: {"name": name, "description": description},
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));
      Categories cartegories = Categories.fromJson(cartegoriesResponse.data);
      return cartegories;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Categories> patchCartegorybyId(
      String token, int id, String name, String description) async {
    try {
      final cartegoriesResponse = await dio.patch('$path/categories/$id',
          data: {"name": name, "description": description},
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));
      Categories cartegories = Categories.fromJson(cartegoriesResponse.data);
      return cartegories;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Categories> deleteCartegorybyId(String token, int id) async {
    try {
      final cartegoriesResponse = await dio.delete('$path/categories/$id',
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));
      Categories cartegories = Categories.fromJson(cartegoriesResponse.data);
      return cartegories;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

//--------------------- Checkout -----------------------------------------//

  Future<Checkout> postCheckout(String token, Checkout checkOut) async {
    final data = checkOut.toJson();
    try {
      final checkOutResponse = await dio.post('$path/checkout',
          data: data,
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));
      Checkout checkooutres = Checkout.fromJson(checkOutResponse.data);
      return checkooutres;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

//--------------------- OrderItem -----------------------------------------//
  Future<List> getorderItem(String token) async {
    List orderItems = [];
    try {
      final orderItemResponse = await dio.get('$path/orderitems',
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));

      List orderItemList = orderItemResponse.data;

      orderItems = orderItemList.map((e) {
        return OrderItem.fromJson(e);
      }).toList();

      return orderItems;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

//--------------------- Orders -----------------------------------------//

  Future<List> getorders(String token) async {
    List orders = [];
    try {
      final orderResponse = await dio.get('$path/orders/',
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));

      List orderList = orderResponse.data;

      orders = orderList.map((e) {
        return Order.fromJson(e);
      }).toList();

      return orders;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

//--------------------- Plan -----------------------------------------//

  Future<List> getPlan(String token) async {
    List plans = [];
    try {
      final planResponse = await dio.get('$path/plan',
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));

      List plansList = planResponse.data;

      plans = plansList.map((e) {
        return Productplan.fromJson(e);
      }).toList();

      return plans;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Productplan> postPlan(String token) async {
    try {
      final planResponse = await dio.post('$path/plan',
          options: Options(headers: {
            'Authorization': 'Bearer $token',
          }));

      Productplan plans = Productplan.fromJson(planResponse.data);

      return plans;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

//--------------------- Product -----------------------------------------//

  Future<Product> postProducts(String token, Product product) async {
    final productdata = product.toJson();
    try {
      final productResponse = await dio.post(
        '$path/products',
        data: productdata,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      Product productsres = Product.fromJson(productResponse.data);

      return productsres;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<List> getAllProduct(String token) async {
    commerceError = '';
    List<Product> products = [];
    try {
      final productResponse = await dio.get(
        '$path/products/all',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      List productsList = productResponse.data;

      // products = productsList.map((e) {
      //   return Product.fromJson(e);
      // }).toList();

      return productsList;
    } on DioException catch (e, trace) {
      commerceError = e.message!;
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw Exception('Failed to fetch products: ${e.message}');
    } catch (e, trace) {
      commerceError = e.toString();
      debugPrint(e.toString());
      debugPrint(trace.toString());
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<List> getproductbylocation(String token, String location) async {
    List<Product> product = [];
    try {
      final productResponse = await dio.get(
        '$path/products/by-location/$location',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      List productsList = productResponse.data;

      product = productsList.map((e) {
        return Product.fromJson(e);
      }).toList();

      return product;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<List> getProductbyUserlocationn(String token) async {
    List<Product> product = [];
    try {
      final productResponse = await dio.get(
        '$path/products/by-user-location/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      List productsList = productResponse.data;

      product = productsList.map((e) {
        return Product.fromJson(e);
      }).toList();

      return product;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future getproductbyId(String token, int id) async {
    try {
      final productResponse = await dio.get(
        '$path/product/$id',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      // Product productsres = Product.fromJson(productResponse.data);

      return productResponse.data;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Product> editproductbyId(String token, int id, Product product) async {
    final productdata = product.toJson();

    try {
      final productResponse = await dio.put(
        '$path/products/$id',
        data: productdata,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      Product productsres = Product.fromJson(productResponse.data);

      return productsres;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Product> patchproductbyId(
      String token, int id, Product product) async {
    final productdata = product.toJson();

    try {
      final productResponse = await dio.patch(
        '$path/products/$id',
        data: productdata,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      Product productsres = Product.fromJson(productResponse.data);

      return productsres;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<void> deleteproductbyId(String token, int id) async {
    try {
      final productResponse = await dio.delete(
        '$path/products/$id',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (productResponse.statusCode == 204) {
        return;
      } else {
        throw (productResponse);
      }
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<void> markasSold(String token, int id) async {
    try {
      final productResponse = await dio.post(
        '$path/products/$id/mark-as-sold',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (productResponse.statusCode == 204) {
        return;
      } else {
        throw (productResponse);
      }
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Rating> getproductRating(String token, int productId) async {
    try {
      final ratingResponse = await dio.post(
        '$path/products/$productId/ratings',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      return Rating.fromJson(ratingResponse.data);
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future deleteproductRating(String token, int productId) async {
    try {
      final ratingResponse = await dio.delete(
        '$path/products/$productId/ratings/delete',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (ratingResponse.statusCode == 204) {
        return;
      } else {
        throw (ratingResponse);
      }
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

// TODO: Subimg check api
  Future postproductSubImg(String token, int productId) async {
    try {
      final ratingResponse = await dio.delete(
        '$path/products/$productId/ratings/delete',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (ratingResponse.statusCode == 204) {
        return;
      } else {
        throw (ratingResponse);
      }
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

//--------------------- Ratings -----------------------------------------//
  ///  (String token, int product, int rating, String review)
  Future postrating(
      String token, int product, int rating, String review) async {
    try {
      final ratingResponse = await dio.post(
        '$path/ratings/',
        data: {
          "product": product,
          "rating": rating,
          "review": review,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return ratingResponse;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future deleterating(String token, int ratingId) async {
    try {
      final ratingResponse = await dio.delete(
        '$path/ratings/$ratingId',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

//--------------------- Stores -----------------------------------------//
  Future<List> getStores(String token) async {
    try {
      final storesResponse = await dio.get(
        '$path/stores',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      List storeList = storesResponse.data;
      print(storeList);

      // stores = productsList.map((e) {
      //   return Stores.fromJson(e);
      // }).toList();

      return storeList;
    } on DioException catch (e, trace) {
      commerceError = e.message!;
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      commerceError = e.toString();
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future postStores(String token, String storename, String description) async {
    try {
      final storeresponse = await dio.post(
        '$path/stores/',
        data: {
          "name": storename,
          "description": description,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      return storeresponse;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future getStoresbyId(String token, int productId) async {
    try {
      final ratingResponse = await dio.post(
        '$path/stores',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future editStores(String token, int productId) async {
    try {
      final ratingResponse = await dio.post(
        '$path/stores',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future patchStores(String token, int productId) async {
    try {
      final ratingResponse = await dio.post(
        '$path/stores',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<bool> deleteStores(String token, int id) async {
    print("DeleteStores called");
    try {
      final deletestoreResponse = await dio.delete(
        '$path/stores/$id',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      print(deletestoreResponse.statusCode);
      if (deletestoreResponse.statusCode == 204) {
        return true;
      } else {
        throw deletestoreResponse.data;
      }
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }
//--------------------- Subscriptions -----------------------------------------//

  Future<List<PromoteProduct>> getSubscriptions(
      String token, int productId) async {
    List<PromoteProduct> subs = [];
    try {
      final subscriptionsResponse = await dio.get(
        '$path/subscriptions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      List subsList = subscriptionsResponse.data;

      subs = subsList.map((e) {
        return PromoteProduct.fromJson(e);
      }).toList();

      return subs;
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<PromoteProduct> postSubscriptions(
      String token, PromoteProduct promoteproduct) async {
    final data = promoteproduct.toJson();
    try {
      final promoteProductResponse = await dio.post(
        '$path/subscriptions',
        data: data,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      return PromoteProduct.fromJson(promoteProductResponse.data);
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }
}
