import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/constants/app_sizes.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';

class GoalsScreen extends StatelessWidget {
  GoalsScreen({super.key});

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
                                color: index < 5 ? kPrimaryColor : kBlack50,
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
                            text: "WhatIsYourGoals".tr,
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
                      Container(
                        height: 400,
                        color: kWhite,
                        child: GridView.builder(
                          padding: EdgeInsets.all(16.0),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 16.0,
                                crossAxisSpacing: 16.0,
                                childAspectRatio: 1.0,
                              ),
                          itemCount: 3,
                          itemBuilder: (context, index) {
                            final goals = [
                              {
                                'img': Assets.imagesWaist,
                                'text': "weightLoss".tr,
                              },
                              {'img': Assets.imagesGym, 'text': "gymWeight".tr},
                              {'img': Assets.imagesBody, 'text': "stayFit".tr},
                            ];
                            return GoalOption(
                              img: goals[index]['img']!,
                              text: goals[index]['text']!,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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

class GoalOption extends StatelessWidget {
  final String text;
  final String img;

  GoalOption({required this.text, required this.img});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kPrimaryColor),
        ),
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            CommonImageView(imagePath: img, height: 40),
            TextWidget(
              text: text,
              size: 14,
              paddingTop: 30,
              weight: FontWeight.w300,
              color: kBlack,
            ),
          ],
        ),
      ),
    );
  }
}
