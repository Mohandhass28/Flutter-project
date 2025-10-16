import 'dart:ui';
import 'package:assessment/core/asset/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(image: AssetImage(AppAssets.screen)),
        gradient: LinearGradient(
          colors: [
            Color.fromRGBO(47, 34, 126, 1),
            Color.fromRGBO(19, 139, 226, 1),
            Color.fromRGBO(47, 34, 126, 1),
          ],
          begin: AlignmentGeometry.topCenter,
          end: AlignmentGeometry.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            SizedBox(
              height: 24,
            ),
            CustomAppBar(),
            SizedBox(
              height: 50,
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(AppAssets.playerDice),
                      Image.asset(AppAssets.userPic),
                    ],
                  ),
                ),
                Image.asset(
                  AppAssets.mainBoard,
                  fit: BoxFit.fitWidth,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(AppAssets.userPic),
                      SvgPicture.asset(AppAssets.playerDice),
                      SizedBox(
                        width: 20,
                      ),
                      Image.asset(AppAssets.sPic),
                    ],
                  ),
                ),
              ],
            ),
            // LayerBlurEmojis(),
            SizedBox(
              height: 50,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 50),

              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(25, 255, 255, 255),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset(AppAssets.rectanglePic),
                  Image.asset(AppAssets.rectangle1Pic),
                  Image.asset(AppAssets.rectangle2Pic),
                  Image.asset(AppAssets.rectangle3Pic),
                  Image.asset(AppAssets.rectangle4Pic),
                  Image.asset(AppAssets.rectangle5Pic),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox.shrink(),
          SvgPicture.asset(AppAssets.score),
          SvgPicture.asset(AppAssets.qustion),
        ],
      ),
    );
  }
}

class LayerBlurEmojis extends StatelessWidget {
  const LayerBlurEmojis({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: 40),
      decoration: BoxDecoration(color: Colors.amber),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
        child: Row(
          children: [],
        ),
      ),
    );
  }
}
