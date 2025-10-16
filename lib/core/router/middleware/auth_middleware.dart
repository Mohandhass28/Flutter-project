import 'package:assessment/core/router/app_routes_config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    if (route == RouterName.ROOT) {
      return RouteSettings(name: RouterName.HOME);
    }

    return null;
  }
}
