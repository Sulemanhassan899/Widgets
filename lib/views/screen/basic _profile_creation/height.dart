import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/constants/app_sizes.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/age.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';
import 'package:wheel_slider/wheel_slider.dart';

class HeightScreen extends StatefulWidget {
  const HeightScreen({super.key});

  @override
  State<HeightScreen> createState() => _HeightScreenState();
}

class _HeightScreenState extends State<HeightScreen>
    with SingleTickerProviderStateMixin {
  final List<String> _tabs2 = ["ft".tr, "in".tr];
  final RxInt selectedTabIndex = 0.obs;

  // Ft range
  final int _ftMin = 3;
  final int _ftMax = 7;

  // Inches range
  final int _inMin = 0;
  final int _inMax = 11;

  final RxInt selectedFt = 5.obs;
  final RxInt selectedIn = 6.obs;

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
                              margin:
                                  EdgeInsets.only(right: index != 5 ? 4 : 0),
                              decoration: BoxDecoration(
                                color:
                                    index < 2 ? kPrimaryColor : kBlack50,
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
                            text: "WhatIsYourHeight".tr,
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
                      Gap(20),

                      // Ft/In Tabs
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: kWhite,
                                border: Border.all(color: kBlack50),
                              ),
                              child: Row(
                                children: List.generate(
                                  _tabs2.length * 2 - 1,
                                  (index) {
                                    if (index % 2 == 1) {
                                      return VerticalDivider(
                                        color: kBlack50,
                                        thickness: 1,
                                        width: 1,
                                      );
                                    } else {
                                      int tabIndex = index ~/ 2;
                                      return Expanded(
                                        child: GestureDetector(
                                          onTap: () =>
                                              selectedTabIndex.value = tabIndex,
                                          child: Obx(() {
                                            bool isSelected =
                                                selectedTabIndex.value ==
                                                    tabIndex;
                                            return AnimatedContainer(
                                              duration:
                                                  Duration(milliseconds: 180),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: isSelected
                                                    ? kPrimaryColor
                                                        .withOpacity(0.2)
                                                    : kWhite,
                                              ),
                                              child: Center(
                                                child: TextWidget(
                                                  text: _tabs2[tabIndex],
                                                  size: 16,
                                                  weight: FontWeight.w600,
                                                  color: isSelected
                                                      ? kPrimaryColor
                                                      : kBlack100,
                                                ),
                                              ),
                                            );
                                          }),
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gap(20),

                      // Ft/In WheelSlider
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          SizedBox(
                            height: 350,
                            width: 60,
                            child: Obx(
                              () => WheelSlider.number(
                                interval: 1,
                                horizontal: false,
                                itemSize: 80,
                                listWidth: 60,
                                verticalListHeight: 300.0,
                                perspective: 0.01,
                                totalCount: _ftMax - _ftMin + 1,
                                initValue: selectedFt.value - _ftMin,
                                unSelectedNumberStyle: TextStyle(
                                  fontSize: 30.0,
                                  color: kBlack100,
                                ),
                                selectedNumberStyle: TextStyle(
                                  fontSize: 30.0,
                                  fontWeight: FontWeight.bold,
                                  color: kBlack,
                                ),
                                currentIndex: selectedFt.value - _ftMin,
                                onValueChanged: (val) {
                                  selectedFt.value = val + _ftMin;
                                },
                                hapticFeedbackType:
                                    HapticFeedbackType.heavyImpact,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 350,
                            width: 60,
                            child: Obx(
                              () => WheelSlider.number(
                                interval: 1,
                                horizontal: false,
                                itemSize: 80,
                                listWidth: 60,
                                verticalListHeight: 300.0,
                                perspective: 0.01,
                                totalCount: _inMax - _inMin + 1,
                                initValue: selectedIn.value - _inMin,
                                unSelectedNumberStyle: TextStyle(
                                  fontSize: 30.0,
                                  color: kBlack100,
                                ),
                                selectedNumberStyle: TextStyle(
                                  fontSize: 30.0,
                                  fontWeight: FontWeight.bold,
                                  color: kBlack,
                                ),
                                currentIndex: selectedIn.value - _inMin,
                                onValueChanged: (val) {
                                  selectedIn.value = val + _inMin;
                                },
                                hapticFeedbackType:
                                    HapticFeedbackType.heavyImpact,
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
                    Get.to(() => AgeScreen());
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
