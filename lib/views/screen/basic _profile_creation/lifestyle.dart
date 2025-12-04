import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/looking_for.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/custom_animated_column.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';


class LifeStyleScreen extends StatefulWidget {
  const LifeStyleScreen({super.key});

  @override
  State<LifeStyleScreen> createState() => _LifeStyleScreenState();
}

class _LifeStyleScreenState extends State<LifeStyleScreen> {
  final double progressValue = 0.4;

  /// Multiple selections stored here
  List<String> selectedOptions = [];

  /// Toggle logic for multiple selection
  void toggleSelection(String title) {
    setState(() {
      if (selectedOptions.contains(title)) {
        selectedOptions.remove(title);
      } else {
        selectedOptions.add(title);
      }
    });
  }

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
                Get.to(() => LookingForScreen());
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
      body: AnimatedListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        physics: BouncingScrollPhysics(),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(60),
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
                text: "Choose Your Lifestyle",
                size: 20,
                weight: FontWeight.w700,
                color: Colors.black,
              ),
              const TextWidget(
                text:
                    "Select all that match your daily vibe. These help us find people who fit your world.",
                size: 14,
                weight: FontWeight.w500,
                color: kSubText2,
                paddingTop: 8,
              ),
              const Gap(20),

              buildOption(
                title: "Smoker (Occasional)",
                isSelected: selectedOptions.contains("Smoker (Occasional)"),
                onTap: () => toggleSelection("Smoker (Occasional)"),
              ),

              buildOption(
                title: "Social Drinker",
                isSelected: selectedOptions.contains("Social Drinker"),
                onTap: () => toggleSelection("Social Drinker"),
              ),

              buildOption(
                title: "Regular Drinker",
                isSelected: selectedOptions.contains("Regular Drinker"),
                onTap: () => toggleSelection("Regular Drinker"),
              ),

              buildOption(
                title: "Cannabis Friendly",
                isSelected: selectedOptions.contains("Cannabis Friendly"),
                onTap: () => toggleSelection("Cannabis Friendly"),
              ),

              buildOption(
                title: "Pet Lover",
                isSelected: selectedOptions.contains("Pet Lover"),
                onTap: () => toggleSelection("Pet Lover"),
              ),

              buildOption(
                title: "Wants Kids",
                isSelected: selectedOptions.contains("Wants Kids"),
                onTap: () => toggleSelection("Wants Kids"),
              ),

              buildOption(
                title: "Don't want kids",
                isSelected: selectedOptions.contains("Don't want kids"),
                onTap: () => toggleSelection("Don't want kids"),
              ),

              buildOption(
                title: "Vegan",
                isSelected: selectedOptions.contains("Vegan"),
                onTap: () => toggleSelection("Vegan"),
              ),

              buildOption(
                title: "Active & Fit",
                isSelected: selectedOptions.contains("Active & Fit"),
                onTap: () => toggleSelection("Active & Fit"),
              ),

              buildOption(
                title: "Vegetarian",
                isSelected: selectedOptions.contains("Vegetarian"),
                onTap: () => toggleSelection("Vegetarian"),
              ),

              buildOption(
                title: "Carnivore",
                isSelected: selectedOptions.contains("Carnivore"),
                onTap: () => toggleSelection("Carnivore"),
              ),

              buildOption(
                title: "Into Nature",
                isSelected: selectedOptions.contains("Into Nature"),
                onTap: () => toggleSelection("Into Nature"),
              ),

              buildOption(
                title: "Hiking",
                isSelected: selectedOptions.contains("Hiking"),
                onTap: () => toggleSelection("Hiking"),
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
        margin: EdgeInsets.only(bottom: 12),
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
