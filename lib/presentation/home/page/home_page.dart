import 'package:assessment/core/router/app_routes_config.dart';
import 'package:assessment/core/theme/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

import '../../../core/asset/app_images.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: AppColor.appBlack,
        ),
        child: OverLayBackHroundIamge(
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(),
              DesignCard(
                boardImage: AppAssets.sboard,

                // cardbgImage: AppAssets.cardBg,
                topText: ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [
                      Color.fromRGBO(248, 58, 185, 1),
                      Color.fromRGBO(245, 17, 20, 1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(bounds),
                  child: Text(
                    "Want Her Heart?",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                bottomText: Text(
                  "Khelo Aur Jeeto!",
                  style: TextStyle(
                    color: Color.fromRGBO(255, 204, 0, 1),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                colorList: [
                  const Color.fromRGBO(14, 10, 37, 1),
                  const Color.fromRGBO(42, 58, 104, 1),
                ],
                bordercolorList: [
                  Color.fromRGBO(132, 55, 199, 1),
                  Color.fromRGBO(247, 180, 35, 1),
                ],
                cardcolorList: [
                  Color.fromRGBO(26, 17, 36, 1),
                  Color.fromRGBO(26, 17, 36, 0.217),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              DesignCard(
                boardImage: AppAssets.card2bg,
                // cardbgImage: AppAssets.cardBG2,
                topText: Text(
                  "Jeeto Coins",
                  style: TextStyle(
                    color: Color.fromRGBO(253, 233, 176, 1),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                bottomText: Text(
                  "& Dil Ka Connection!",
                  style: TextStyle(
                    color: Color.fromRGBO(224, 119, 0, 1),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                colorList: [
                  const Color.fromARGB(0, 185, 142, 35),
                  const Color.fromARGB(77, 201, 136, 25),
                ],
                bordercolorList: [
                  Color.fromRGBO(245, 221, 46, 1),
                  Color.fromRGBO(228, 157, 18, 1),
                ],
                cardcolorList: [
                  Color.fromRGBO(55, 41, 12, 0.741),
                  Color.fromRGBO(55, 41, 12, 0.641),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OverLayBackHroundIamge extends StatelessWidget {
  const OverLayBackHroundIamge({
    super.key,
    required this.content,
  });

  final Widget content;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          bottom: -200,
          child: Opacity(
            opacity: .7,
            child: Image.asset(
              AppAssets.bgImage,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned.fill(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [content],
          ),
        ),
      ],
    );
  }
}

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                ),
              ),
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [
                    Color.fromRGBO(246, 230, 49, 1),
                    Color.fromRGBO(255, 171, 1, 1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ).createShader(bounds),
                child: const Text(
                  "Challenge & Connect",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
          SvgPicture.asset(AppAssets.appBarIcon),
        ],
      ),
    );
  }
}

class DesignCard extends StatelessWidget {
  const DesignCard({
    super.key,
    required this.topText,
    required this.bottomText,
    required this.boardImage,
    required this.colorList,
    this.cardbgImage,
    required this.bordercolorList,
    required this.cardcolorList,
  });

  final Widget topText;
  final Widget bottomText;
  final String boardImage;
  final String? cardbgImage;

  final List<Color> colorList;
  final List<Color> bordercolorList;
  final List<Color> cardcolorList;

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: MediaQuery.of(context).size.height * .34,
      clipBehavior: Clip.none,
      margin: EdgeInsets.symmetric(horizontal: 3),

      decoration: BoxDecoration(
        border: GradientBoxBorder(
          gradient: LinearGradient(
            colors: bordercolorList,
            begin: AlignmentGeometry.topLeft,
            end: AlignmentGeometry.bottomRight,
          ),
          width: 4,
        ),
        borderRadius: BorderRadius.circular(25),
        gradient: LinearGradient(colors: cardcolorList),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // if (cardbgImage != null)
          //   Image.asset(
          //     cardbgImage!,
          //     fit: BoxFit.fill,
          //     width: MediaQuery.of(context).size.width * 1,
          //     height: MediaQuery.of(context).size.height * .34,
          //   ),
          // Positioned(
          //   bottom: -40,
          //   child: Image.asset(
          //     AppAssets.rectangleHideMask,
          //     fit: BoxFit.fill,
          //     width: MediaQuery.of(context).size.width,
          //   ),
          // ),
          // Positioned(
          //   left: 0,
          //   top: 10,
          //   bottom: 60,
          //   child: Image.asset(
          //     AppAssets.hideMask,
          //     width: MediaQuery.of(context).size.width * .5,
          //     // height: MediaQuery.of(context).size.height * .6,
          //     fit: BoxFit.fill,
          //   ),
          // ),
          // Positioned.fill(
          //   right: 40,
          //   child: Image.asset(
          //     AppAssets.hideMask,
          //   ),
          // ),
          // Positioned.fill(
          //   left: 270,
          //   top: -20,
          //   child: Image.asset(
          //     AppAssets.hideMask,
          //     height: 20,
          //     fit: BoxFit.fill,
          //   ),
          // ),
          // Positioned.fill(
          //   left: 70,
          //   top: 10,
          //   child: Image.asset(
          //     AppAssets.hideMask,
          //     height: 20,
          //     fit: BoxFit.fill,
          //   ),
          // ),
          // Positioned.fill(
          //   left: -10,
          //   top: 200,
          //   child: Image.asset(
          //     AppAssets.rectangleHideMask,
          //     height: 20,
          //     fit: BoxFit.fill,
          //   ),
          // ),
          // Positioned(
          //   top: 0,
          //   left: 0,
          //   right: 0,
          //   child:
          // ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    // margin: EdgeInsets.only(left: 20),
                    constraints: BoxConstraints(maxWidth: 140),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        topText,
                        bottomText,
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Image.asset(
                    boardImage,
                    fit: BoxFit.contain,
                    width: MediaQuery.of(context).size.width * .5,
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * .8,
                  child: Text(
                    "Win the match to unlock 1:1 audio call at 50% OFF!",
                    style: TextStyle(
                      color: Color.fromRGBO(74, 251, 94, 1),
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Positioned(
          //   bottom: 65,
          //   left: 20,
          //   child: Column(
          //     children: [
          //       SizedBox(
          //         width: MediaQuery.of(context).size.width * .8,
          //         child: Text(
          //           "Win the match to unlock 1:1 audio call at 50% OFF!",
          //           style: TextStyle(
          //             color: Color.fromRGBO(74, 251, 94, 1),
          //             fontSize: 16,
          //           ),
          //           textAlign: TextAlign.justify,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          _bottomBar(context, colorList),
        ],
      ),
    );
  }

  _bottomBar(BuildContext context, List<Color> colorList) {
    return Container(
      // width: MediaQuery.of(context).size.width * .941,
      // height: 70,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colorList,
          begin: AlignmentGeometry.topCenter,
          end: AlignmentGeometry.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Entry Coins",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(32, 59, 134, 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  spacing: 8,
                  children: [
                    SvgPicture.asset(AppAssets.coin),
                    Text(
                      "25 Coins",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          PlayNowGlossyButton(),
        ],
      ),
    );
  }
}

class PlayNowGlossyButton extends StatelessWidget {
  const PlayNowGlossyButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(RouterName.PAGE2);
      },
      child: Container(
        width: 120,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2EE52E), // bright green top
              Color(0xFF0B8C00), // deep green bottom
            ],
          ),
          border: Border.all(
            color: Color(0xFF006000),
            width: 2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFF2EE52E),
              blurStyle: BlurStyle.inner,
              blurRadius: 5,
              offset: Offset(0, 0),
              spreadRadius: 2,
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 22,
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white54,
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Center(
              child: Stack(
                children: [
                  Text(
                    'Play Now',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 2.5
                        ..color = const Color(0xFF004B00), // dark outline
                    ),
                  ),
                  const Text(
                    'Play Now',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
