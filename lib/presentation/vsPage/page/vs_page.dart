import 'package:assessment/core/asset/app_images.dart';
import 'package:assessment/core/router/app_routes_config.dart';
import 'package:assessment/presentation/vsPage/controller/vs_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class VsPage extends StatefulWidget {
  const VsPage({super.key});

  @override
  State<VsPage> createState() => _VsPageState();
}

class _VsPageState extends State<VsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.find<VsController>().startTimer();
    });
  }

  @override
  Widget build(BuildContext context) {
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(AppAssets.playerImage1),
                    Text(
                      "Rocky",
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Image.asset(AppAssets.vS),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    Image.asset(AppAssets.playerImage2),
                    Text(
                      "Juliee",
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 130,
            child: Column(
              children: [
                Image.asset(AppAssets.diceImageg),
                SizedBox(
                  height: 10,
                ),
                Obx(() {
                  final vsController = Get.find<VsController>();
                  return Column(
                    children: [
                      SvgPicture.asset(
                        AppAssets.clock,
                        width: 32,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "00:${vsController.timer.value}",
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
