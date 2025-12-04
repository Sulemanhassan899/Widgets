import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:wheel_slider/wheel_slider.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/constants/app_sizes.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/goals.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';
import '../../../generated/assets.dart';

class WeightScreen extends StatefulWidget {
  const WeightScreen({super.key});

  @override
  State<WeightScreen> createState() => _WeightScreenState();
}

class _WeightScreenState extends State<WeightScreen>
    with SingleTickerProviderStateMixin {
  final RxInt selectedWeight = 70.obs; // Default weight

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: AppSizes.DEFAULT,
              children: [
                Padding(
                  padding: AppSizes.VERTICAL,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Progress indicator
                      Row(
                        children: List.generate(
                          6,
                          (index) => Expanded(
                            child: Container(
                              height: 4,
                              margin: EdgeInsets.only(
                                right: index != 5 ? 4 : 0,
                              ),
                              decoration: BoxDecoration(
                                color: index < 4 ? kPrimaryColor : kBlack50,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Gap(40),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextWidget(
                            text: "WhatIsYourWeight".tr,
                            size: 22,
                            textAlign: TextAlign.center,
                            weight: FontWeight.w600,
                            color: kBlack,
                          ),
                          Gap(12),
                          TextWidget(
                            text:
                                "WeCollectThisDataForPersonalizationToHelpYouGetPersonalizedDietsExercises"
                                    .tr,
                            size: 16,
                            lineHeight: 1.6,
                            textAlign: TextAlign.center,
                            weight: FontWeight.w300,
                            color: kBlack150,
                          ),
                        ],
                      ),
                      Gap(32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 290,
                            width: 150,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Obx(() {
                              return ListWheelScrollView.useDelegate(
                                itemExtent: 80,
                                diameterRatio: 1.5,
                                physics: FixedExtentScrollPhysics(),
                                perspective: 0.003,
                                onSelectedItemChanged: (index) {
                                  selectedWeight.value =
                                      index + 30; // 30–300 lbs
                                },
                                childDelegate: ListWheelChildBuilderDelegate(
                                  builder: (context, index) {
                                    int displayWeight = index + 30;
                                    bool isSelected =
                                        displayWeight == selectedWeight.value;
                                    return Center(
                                      child: Container(
                                        width: 113,
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          border: Border.symmetric(
                                            horizontal: BorderSide(
                                              color:
                                                  isSelected
                                                      ? kPrimaryColor
                                                      : kTransperentColor,
                                              width: 2,
                                            ),
                                          ),
                                        ),
                                        child: TextWidget(
                                          text: '$displayWeight lbs',
                                          size: 24,
                                          textAlign: TextAlign.center,
                                          weight:
                                              isSelected
                                                  ? FontWeight.w600
                                                  : FontWeight.w400,
                                          color:
                                              isSelected
                                                  ? kPrimaryColor
                                                  : kBlack100,
                                        ),
                                      ),
                                    );
                                  },
                                  childCount: 271, // 30–300 lbs
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom navigation
          Container(
            padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            decoration: BoxDecoration(
              color: kPrimaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Previous button
                TextButton.icon(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Icon(
                    Icons.arrow_back_ios_outlined,
                    color: Colors.black,
                    size: 16,
                  ),
                  label: TextWidget(
                    text: "Previous".tr,
                    size: 16,
                    weight: FontWeight.w500,
                    color: kBlack,
                  ),
                ),

                // Continue button
                MyButton(
                  height: 44,
                  width: 139,
                  radius: 10,
                  customChild: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextWidget(
                        text: "Continue".tr,
                        size: 14,
                        weight: FontWeight.w600,
                        color: kPrimaryColor,
                      ),
                      CommonImageView(
                        imagePath: Assets.imagesArrowNext,
                        height: 16,
                      ),
                    ],
                  ),
                  buttonText: "",
                  backgroundColor: kWhite,
                  fontColor: kPrimaryColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  onTap: () {
                    Get.to(() => GoalsScreen());
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
