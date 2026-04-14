import 'package:flutter/material.dart';
import '../screens/products/product_detail_screen.dart';
import '../screens/users/user_screen.dart';


class Routes {
  static const String user = '/user';
  static const String productDetail = '/product-detail';

  static Map<String, WidgetBuilder> routes = {
    user: (context) => const UserScreen(),
    productDetail: (context) => const ProductDetailScreen(),
  };
}
