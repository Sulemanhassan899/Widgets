import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/lifestyle.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/custom_animated_column.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';

class AddPhotoScreen extends StatefulWidget {
  const AddPhotoScreen({super.key});

  @override
  State<AddPhotoScreen> createState() => _AddPhotoScreenState();
}

class _AddPhotoScreenState extends State<AddPhotoScreen> {
  int selectedStatus = 1;
  final double progressValue = 0.3;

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
                Get.to(() => LifeStyleScreen());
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
                        color: kPrimaryColor,
                        minHeight: 8,
                      ),
                    ),
                  ),
                  Gap(30),
                  TextWidget(
                    text: "Skip",
                    size: 16,
                    weight: FontWeight.w500,
                    color: kPrimaryColor,
                  ),
                ],
              ),

              Gap(20),
              const TextWidget(
                text: "Add your Pictures/Video",
                size: 20,
                weight: FontWeight.w700,
                color: Colors.black,
              ),
              const TextWidget(
                text: "Maximize your photos & Intro video and get you want.",
                size: 14,
                paddingTop: 8,
                weight: FontWeight.w500,
                color: kSubText2,
              ),

              const Gap(20),
              Row(
                children: [
                  Bounce(
                    child: Container(
                      height: 260,
                      width: 100,
                      decoration: BoxDecoration(
                        color: kPrimaryColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: kPrimaryColor, width: 1.5),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.add, color: kPrimaryColor, size: 30),
                            SizedBox(height: 6),
                            const TextWidget(
                              text: "Add more",
                              size: 15,
                              color: kPrimaryColor2,
                              weight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  CommonImageView(
                    imagePath: Assets.imagesProfileMainChatAvatar,
                    height: 260,
                    radius: 20,
                  ),
                ],
              ),

              const SizedBox(height: 30),
              const TextWidget(
                text: "PREVIEW",
                size: 15,
                weight: FontWeight.w500,
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 75,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 8,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    return index < 2
                        ? CommonImageView(imagePath: Assets.imagesTrash)
                        : CommonImageView(
                          imagePath: Assets.imagesPerson,
                          height: 75,
                        );
                  },
                ),
              ),

              const Gap(40),
            ],
          ),
        ],
      ),
    );
  }
}
