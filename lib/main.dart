import 'package:assessment/core/router/app_routes_config.dart';
import 'package:assessment/core/theme/app_theme.dart';
import 'package:assessment/presentation/vsPage/controller/vs_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(VsController());

  debugPrint = (String? message, {int? wrapWidth}) {};
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final List<GetPage> getPages = RouteManager.pages;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: getPages,
      theme: AppTheme.darkTheme,
      initialRoute: RouterName.ROOT,
    );
  }
}
