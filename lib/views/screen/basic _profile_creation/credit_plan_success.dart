// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/custom_animated_column.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';

class CreditPlanSuccessScreen extends StatefulWidget {
  const CreditPlanSuccessScreen({super.key});

  @override
  State<CreditPlanSuccessScreen> createState() =>
      _CreditPlanSuccessScreenState();
}

class _CreditPlanSuccessScreenState extends State<CreditPlanSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,
      body: AnimatedListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        physics: BouncingScrollPhysics(),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(50),
              // Back Button
              Align(
                alignment: Alignment.centerLeft,
                child: Bounce(
                  onTap: () => Get.back(),
                  child: CommonImageView(
                    imagePath: Assets.imagesBack,
                    height: 50,
                  ),
                ),
              ),
              Gap(20),
              const TextWidget(
                text: "Your Customized\nRoadmap to Credit Success",
                size: 20,
                weight: FontWeight.w700,
                color: Colors.black,
              ),
              const Gap(12),
              TextWidget(
                text:
                    "Here's your personalized step-by-step plan to improve your credit and reach your financial goals.",
                size: 16,
                color: kSubText2,
              ),
              const Gap(32),

              // Collection Review
              _buildPlanCard(
                title: "Collection Review",
                subtitle:
                    "To help you achieve lasting results, we suggest settling these accounts so they can be permanently removed.",
              ),
              const Gap(16),

              // Credit Utilization
              _buildPlanCard(
                title: "Credit Utilization",
                subtitle:
                    "Reduce your credit card balances to 10% to give your score a boost",
              ),
              const Gap(16),

              // Credit Building
              _buildPlanCard(
                title: "Credit Building",
                subtitle:
                    "No active credit accounts found. Explore recommend cards to boost your scores.",
              ),
              const Gap(16),

              // Payment History
              _buildPlanCard(
                title: "Payment History",
                subtitle:
                    "Some accounts show recent late payments. Try to keep all future payments on time. Payment history makes up 35% of your credit score",
              ),
              const Gap(40),

              // Start Plan Button
              MyButton(
                onTap: () {
                },
                buttonText: "Start Plan",
                backgroundColor: Colors.black,
                fontColor: Colors.white,
                height: 60,
                radius: 30,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              const Gap(40),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard({required String title, required String subtitle}) {
    return Row(
      children: [
        Container(
          height: 80,
          width: 3,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: kPrimaryColor,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  text: title,
                  size: 18,
                  weight: FontWeight.w700,
                  color: Colors.black,
                ),
                const Gap(8),
                TextWidget(text: subtitle, size: 15, color: kSubText2),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
