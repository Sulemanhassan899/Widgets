import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/custom_animated_column.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/my_textfeild.dart';
import 'package:widegts/views/widgets/text_widget.dart';

class EarthControlledScreen extends StatefulWidget {
  const EarthControlledScreen({super.key});

  @override
  State<EarthControlledScreen> createState() => _EarthControlledScreenState();
}

class _EarthControlledScreenState extends State<EarthControlledScreen> {
  int selectedStatus = 1;
  final double progressValue = 0.55;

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
              onTap: () {},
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
                text: "Is Earth controlled by extraterrestrials?",
                size: 20,
                weight: FontWeight.w700,
                color: Colors.black,
              ),
              Gap(8),
              Row(
                spacing: 6,
                children: [
                  TextWidget(
                    text: "If Yes , Tag",
                    size: 14,
                    weight: FontWeight.w400,
                    color: kSubText2,
                  ),
                  TextWidget(
                    text: "Earth is controlled",
                    size: 14,
                    weight: FontWeight.w400,
                    color: kPrimaryColor2,
                  ),
                ],
              ),
              const Gap(20),

              buildOption(
                title: "Yes",
                isSelected: selectedStatus == 0,
                onTap: () => setState(() => selectedStatus = 0),
              ),
              const Gap(12),

              buildOption(
                title: "No",
                isSelected: selectedStatus == 1,
                onTap: () => setState(() => selectedStatus = 1),
              ),
              const Gap(12),

              buildOption(
                title: "Not Sure",
                isSelected: selectedStatus == 2,
                onTap: () => setState(() => selectedStatus = 2),
              ),
              const Gap(12),
              Divider(color: kDividerColor),
              const Gap(12),
              MyTextField(
                hint: "Earth is Controlled",
                label: "Tag",
                hintColor: kBlack,
                labelColor: kSubText2,
                labelSize: 14,
                isObSecure: true,
                radius: 25,
                onChanged: (_) => setState(() {}),
              ),
              const Gap(40),
            ],
          ),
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
