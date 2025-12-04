import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/constants/app_sizes.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/weight.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';

import '../../../generated/assets.dart';

class AgeScreen extends StatelessWidget {
  AgeScreen({super.key});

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
                                color: index < 3 ? kPrimaryColor : kBlack50,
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
                            text: "WhatIsYourAge".tr,
                            size: 22,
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
                            child: ListWheelScrollView.useDelegate(
                              itemExtent: 80,
                              diameterRatio: 1.5,
                              physics: FixedExtentScrollPhysics(),
                              perspective: 0.003,
                              onSelectedItemChanged: (index) {},
                              childDelegate: ListWheelChildBuilderDelegate(
                                builder: (context, index) {
                                  int displayNumber = index;
                                  bool isSelected = displayNumber == "10";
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
                                            width: 1,
                                          ),
                                        ),
                                      ),
                                      child: TextWidget(
                                        text: '$displayNumber',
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
                                childCount:
                                    100, // Number of items in the picker
                              ),
                            ),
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
            padding: EdgeInsets.only(top: 24, bottom: 24, right: 16, left: 16),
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
                    Get.to(() => WeightScreen());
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
