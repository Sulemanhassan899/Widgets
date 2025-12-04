// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/connect_credit_account.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';

class UploadLicenseScreen extends StatefulWidget {
  const UploadLicenseScreen({super.key});

  @override
  State<UploadLicenseScreen> createState() => _UploadLicenseScreenState();
}

class _UploadLicenseScreenState extends State<UploadLicenseScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyButton(
              buttonText: "Upload",
              backgroundColor: kBlack,
              fontColor: Colors.white,
              onTap: () {},
              height: 55,
              radius: 30,
              hasgrad: false,
            ),
            Gap(16),
            MyButton(
              buttonText: "Skip this step",
              backgroundColor: Colors.white,
              fontColor: kBlack,
              onTap: () {
                Get.to(() => ConnectCreditAccountScreen());
              },
              height: 55,
              radius: 30,
              hasgrad: false,
            ),
            Gap(40),
          ],
        ),
      ),
      backgroundColor: kbackground,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Gap(100),
            Align(
              alignment: Alignment.centerLeft,
              child: TextWidget(
                text: "Step 1/2",
                size: 14,
                color: kPrimaryColor,
                weight: FontWeight.w500,
              ),
            ),
            Gap(8),
            Align(
              alignment: Alignment.centerLeft,
              child: TextWidget(
                text: "Complete your profile",
                size: 24,
                color: kBlack,
                weight: FontWeight.w600,
              ),
            ),
            Spacer(),
            // Icon Circle
            CommonImageView(imagePath: Assets.imagesPerson, height: 80),
            Gap(30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  TextWidget(
                    text: "Upload Driving License",
                    size: 18,
                    weight: FontWeight.w700,
                    color: kBlack,
                  ),
                  Gap(10),
                  TextWidget(
                    text:
                        "Please upload a photo of your driver's license and proof of your Social Security number to include with your dispute letters.",
                    size: 16,
                    color: kSubText2,

                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
