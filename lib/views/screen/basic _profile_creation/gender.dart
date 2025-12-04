// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/constants/app_sizes.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/height.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';

class GenderSelectionScreen extends StatelessWidget {
  GenderSelectionScreen({super.key});

  final RxString selectedGender = "".obs;

  final List<Map<String, String>> genderOptions = [
    {'label': "male".tr, 'img': Assets.imagesMale},
    {'label': "female".tr, 'img': Assets.imagesFemale},
    {'label': "nonbinary".tr, 'img': Assets.imagesNonbinary},
    {'label': "preferNotToSay".tr, 'img': Assets.imagesNone},
  ];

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
                                color: index == 0 ? kPrimaryColor : kWhite,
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
                            text: "HowDoYouIdentify".tr,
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
                      // Gender options
                      ...genderOptions.map(
                        (option) => Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: Obx(
                            () => GestureDetector(
                              onTap: () {
                                selectedGender.value = option['label']!;
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      selectedGender.value == option['label']
                                          ? kPrimaryColor.withOpacity(0.2)
                                          : kWhite,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color:
                                        selectedGender.value == option['label']
                                            ? kPrimaryColor
                                            : Colors.grey.shade300,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    CommonImageView(
                                      imagePath: option['img']!,
                                      height: 24,
                                      width: 24,
                                    ),
                                    const Gap(12),
                                    TextWidget(
                                      text: option['label']!,
                                      size: 18,
                                      lineHeight: 1.3,
                                      textAlign: TextAlign.center,
                                      weight: FontWeight.w600,
                                      color: kBlack,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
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
                    if (selectedGender.value.isNotEmpty) {
                      Get.to(() => HeightScreen());
                    } else {
                      Get.snackbar(
                        "Error".tr,
                        "PleaseSelectGender".tr,
                        backgroundColor: Colors.redAccent,
                        colorText: Colors.white,
                      );
                    }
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
