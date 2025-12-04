import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/material_status.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/custom_animated_column.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';


class GenderSelectionScreen2 extends StatefulWidget {
  const GenderSelectionScreen2({super.key});

  @override
  State<GenderSelectionScreen2> createState() => _GenderSelectionScreen2State();
}

class _GenderSelectionScreen2State extends State<GenderSelectionScreen2> {
  int selectedGender = 0; // 0 = Male, 1 = Female
  final double progressValue = 0.2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyButton(
              buttonText: "Next",
              onTap: () {
                // Go to Marital Screen
                Get.to(() => MaritalStatusScreen());
              },
              height: 60,
              radius: 30,
              fontColor: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            Gap(40),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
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
            text: "Gender",
            size: 20,
            weight: FontWeight.w700,
            color: Colors.black,
          ),
          const Gap(8),
          TextWidget(
            text: "Please select your gender for better preferences.",
            size: 15,
            color: kSubText2,
          ),
          const Gap(20),

          /// Male
          buildOption(
            title: "Male",
            isSelected: selectedGender == 0,
            onTap: () => setState(() => selectedGender = 0),
          ),
          const Gap(12),

          /// Female
          buildOption(
            title: "Female",
            isSelected: selectedGender == 1,
            onTap: () => setState(() => selectedGender = 1),
          ),

          const Gap(40),
        ],
      ),
    );
  }

  Widget buildOption({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Bounce(
      onTap: onTap,
      duration: const Duration(milliseconds: 120),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor2.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? kPrimaryColor2 : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget(
              text: title,
              size: 16,
              weight: FontWeight.w600,
              color: isSelected ? kPrimaryColor2 : Colors.black,
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? kPrimaryColor2 : Colors.grey,
                ),
              ),
              child:
                  isSelected
                      ? Center(
                        child: Container(
                          width: 11,
                          height: 11,
                          decoration: const BoxDecoration(
                            color: kPrimaryColor2,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                      : const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}
