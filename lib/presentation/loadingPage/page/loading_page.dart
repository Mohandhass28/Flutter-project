import 'package:assessment/core/asset/app_images.dart';
import 'package:assessment/core/router/app_routes_config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoadingPage extends StatelessWidget {
  const LoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(
      Duration(seconds: 2),
      () {
        Get.toNamed(RouterName.VSPAGE);
      },
    );
    return Scaffold(
      backgroundColor: const Color.fromARGB(63, 255, 255, 255),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppAssets.page2bgimage,
              fit: BoxFit.fitHeight,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
            ),
          ),
          Positioned(
            top: -40,
            left: 0,
            right: 0,
            child: Image.asset(AppAssets.ludo),
          ),
          Positioned.fill(
            child: Image.asset(AppAssets.solarImage),
          ),
          Positioned(
            bottom: 140,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "Loading...",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Image.asset(AppAssets.loadingImage2),
          ),
        ],
      ),
    );
  }
}
