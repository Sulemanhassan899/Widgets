import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/gender.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/custom_animated_column.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/my_textfeild.dart';
import 'package:widegts/views/widgets/text_widget.dart';

class PerosnalInformationScreen extends StatefulWidget {
  const PerosnalInformationScreen({super.key});

  @override
  State<PerosnalInformationScreen> createState() =>
      _PerosnalInformationScreenState();
}

class _PerosnalInformationScreenState extends State<PerosnalInformationScreen> {
  final double progressValue = 0.1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyButton(
              onTap: () {
                Get.to(() => GenderSelectionScreen());
              },
              buttonText: "Next",
              fontColor: Colors.white,
              height: 60,
              radius: 30,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            const Gap(40),
          ],
        ),
      ),
      body: AnimatedListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        physics: BouncingScrollPhysics(),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(60),
              // Back Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Bounce(
                    onTap: () => Get.back(),
                    child: CommonImageView(
                      imagePath: Assets.imagesBack,
                      height: 50,
                    ),
                  ),
                  // Core Plan Card
                  Gap(30),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progressValue,
                        borderRadius: BorderRadius.circular(12),
                        backgroundColor: kWhite,
                        color: kPrimaryColor2,
                        minHeight: 8,
                      ),
                    ),
                  ),
                  Gap(30),
                  TextWidget(
                    text: "Skip",
                    size: 16,
                    weight: FontWeight.w500,
                    color: kPrimaryColor2,
                  ),
                ],
              ),
              Gap(20),
              const TextWidget(
                text: "Personal Information",
                size: 20,
                weight: FontWeight.w700,
                color: Colors.black,
              ),
              const Gap(12),
              TextWidget(
                text:
                    "Please enter your personal information for matching the best partner.",
                size: 16,
                color: kSubText2,
              ),
              const Gap(32),
              MyTextField(
                labelColor: kSubText2,
                label: "Full Name",
                hintWeight: FontWeight.w600,
                hintsize: 16,
                labelSize: 12,
                hint: "Christopher Henry",
                hintColor: kBlack,
                radius: 25,
              ),
              MyTextField(
                labelColor: kSubText2,

                maxLines: 6,
                label: "Biography",
                hintWeight: FontWeight.w600,
                hintsize: 16,
                labelSize: 12,
                hint: "lorem ipsum dolor ist amet",
                hintColor: kBlack,
                radius: 25,
              ),

              // Start Plan Button
            ],
          ),
        ],
      ),
    );
  }
}
