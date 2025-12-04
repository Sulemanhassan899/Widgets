import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/constants/app_sizes.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/gender.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';


class CreateMainScreen extends StatefulWidget {
  const CreateMainScreen({super.key});

  @override
  State<CreateMainScreen> createState() => _CreateMainScreenState();
}

class _CreateMainScreenState extends State<CreateMainScreen> {
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: AppSizes.DEFAULT,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Gap(80),
                      CommonImageView(
                        imagePath: Assets.imagesCreate,
                        height: 315,
                        width: 240,
                      ),
                      // Title and subtitle

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextWidget(
                            paddingTop: 38,
                            text:
                             "LetsCreateYourProfile".tr,
                            size: 20,
                            weight: FontWeight.w600,
                            color: kBlack,
                          ),
                          Gap(12),
                          TextWidget(
                            paddingTop: 13,
                            text:
                                "CreateYourProfileAndGetMotivatedWithCustomizedExercisesAndDietsCreateYourOwnDietBasedOnYourProfile".tr,
                            size: 16,
                            lineHeight: 1.6,
                            textAlign: TextAlign.center,
                            weight: FontWeight.w300,
                            color: kBlack150,
                          ),
                        ],
                      ),

                      // Gender options
                    ],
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
                  TextButton(
                    onPressed: () {
                    },
                    child: Text(
                      "skip".tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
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
                          text: 
                          "LetsDoIt".tr,
                          size: 14,
                          weight: FontWeight.w600,
                          color: kPrimaryColor,
                        ),
                        CommonImageView(
                          imagePath: Assets.imagesArrowNext,
                          height: 16,
                        )
                      ],
                    ),
                    buttonText: "",
                    backgroundColor: kWhite,
                    fontColor: kPrimaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    onTap: () {
                      Get.to(() => GenderSelectionScreen());
                    },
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
