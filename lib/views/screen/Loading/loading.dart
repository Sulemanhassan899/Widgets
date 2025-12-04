import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/constants/app_sizes.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/text_widget.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({Key? key}) : super(key: key);

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  double progress = 0.0;
  int currentIndex = 0;

  final List<Map<String, dynamic>> loadingSteps = [
    {
      "image": Assets.imagesLoading1,
      "text": "ExcellentTheyDefineTheBusinessForYouItWillTakeAFewMoments".tr,
    },
    {
      "image": Assets.imagesLoading2,
      "text": "HangTightWereAnalyzingTheDataToProvideInsights".tr,
    },
    {
      "image": Assets.imagesLoading3,
      "text": "GreatFinalizingTheSetupProcessAlmostThere".tr,
    },
    {
      "image": Assets.imagesLoading4,
      "text": "All done! You're ready to get started!",
    },
  ];

  late Timer progressTimer;
  late Timer stepTimer;

  @override
  void initState() {
    super.initState();

    // Timer to update progress bar
    progressTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        progress += 0.01;
        if (progress >= 1.0) {
          timer.cancel();
          //Get.to(() => HeightScreen());
        }
      });
    });

    // Timer to change image and text every 2 seconds
    stepTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      setState(() {
        currentIndex = (currentIndex + 1) % loadingSteps.length;
      });
    });
  }

  @override
  void dispose() {
    progressTimer.cancel();
    stepTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CommonImageView(
                imagePath: loadingSteps[currentIndex]["image"],
                height: 250,
              ),
              Gap(16),

              // Linear progress bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey[300],
                  color: kPrimaryColor,
                  minHeight: 4,
                ),
              ),
              Gap(16),
              TextWidget(
                text: loadingSteps[currentIndex]["text"],
                size: 22,
                textAlign: TextAlign.center,
                weight: FontWeight.w600,
                color: kBlack,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
