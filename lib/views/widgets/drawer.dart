import 'dart:ui';

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/Demo/demo_screen.dart';
import 'package:widegts/views/screen/Demo/demo_screen2.dart';
import 'package:widegts/views/screen/Demo/demo_screen3.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/add_photo.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/age.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/aliens.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/connect_credit_account.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/create_main.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/credit_plan_success.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/date_of_birth.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/earth_controlled.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/enable_location.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/gender.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/gender_selection.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/goals.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/goverment.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/height.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/lifestyle.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/looking_for.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/material_status.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/personal_info.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/upload_driving_liscenes.dart';
import 'package:widegts/views/screen/basic%20_profile_creation/weight.dart';
import 'package:widegts/views/screen/languages/language.dart';
import 'package:widegts/views/widgets/custom_animated_row.dart';
import 'package:widegts/views/widgets/text_widget.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  bool isDisputesExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: kWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(60),
            _buildHeader(),
            Gap(20),
            const Divider(height: 1, color: Colors.black12),
            Gap(16),

            // ✅ Drawer Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildItem(
                    icon: Assets.imagesHome,
                    title: 'Home',
                    onTap: () {
                      Get.to(() => WidgetsShowSaseScreen());
                    },
                  ),

                  Divider(color: kDividerColor),
                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Demo 2',
                    onTap: () {
                      Get.to(() => WidgetsShowSaseScreen2());
                    },
                  ),
                  Divider(color: kDividerColor),
                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Demo 3',
                    onTap: () {
                      Get.to(() => WidgetsShowSaseScreen3());
                    },
                  ),
                  Divider(color: kDividerColor),
                  _buildItem(
                    icon: Assets.imagesHome,
                    title: 'Languges',
                    onTap: () {
                      Get.to(() => LanguageSelectionScreen());
                    },
                  ),
                  Divider(color: kDividerColor),
                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Age',
                    onTap: () {
                      Get.to(() => AgeScreen());
                    },
                  ),

                  Divider(color: kDividerColor),
                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Weight',
                    onTap: () {
                      Get.to(() => WeightScreen());
                    },
                  ),
                  Divider(color: kDividerColor),
                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Gender',
                    onTap: () {
                      Get.to(() => GenderSelectionScreen());
                    },
                  ),
                  Divider(color: kDividerColor),
                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Height',
                    onTap: () {
                      Get.to(() => HeightScreen());
                    },
                  ),
                  Divider(color: kDividerColor),
                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Goals',
                    onTap: () {
                      Get.to(() => GoalsScreen());
                    },
                  ),
                  Divider(color: kDividerColor),
                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Upload License Screen',
                    onTap: () {
                      Get.to(() => UploadLicenseScreen());
                    },
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Upload License Screen',
                    onTap: () {
                      Get.to(() => UploadLicenseScreen());
                    },
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Credit Plan Success Screen',
                    onTap: () {
                      Get.to(() => CreditPlanSuccessScreen());
                    },
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Connect Credit Account Screen',
                    onTap: () {
                      Get.to(() => ConnectCreditAccountScreen());
                    },
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Aliens Screen',
                    onTap: () => Get.off(() => AliensScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Add Photo Screen',
                    onTap: () => Get.off(() => AddPhotoScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Create Main Screen',
                    onTap: () => Get.off(() => CreateMainScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Birth Date Screen',
                    onTap: () => Get.off(() => BirthDateScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Earth Controlled Screen',
                    onTap: () => Get.off(() => EarthControlledScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Enable Location Screen',
                    onTap: () => Get.off(() => EnableLocationScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Gender Selection Screen',
                    onTap: () => Get.off(() => GenderSelectionScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Gender Selection Screen 2',
                    onTap: () => Get.off(() => GenderSelectionScreen2()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Government Screen',
                    onTap: () => Get.off(() => GovermentScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Lifestyle Screen',
                    onTap: () => Get.off(() => LifeStyleScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Looking For Screen',
                    onTap: () => Get.off(() => LookingForScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Marital Status Screen',
                    onTap: () => Get.off(() => MaritalStatusScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Personal Information Screen',
                    onTap: () => Get.off(() => PerosnalInformationScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesSearchBlack,
                    title: 'Upload License Screen',
                    onTap: () => Get.off(() => UploadLicenseScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildExpandableItem(
                    icon: Assets.imagesShare,
                    title: ' Report',
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSubItem('Report 1', () {}),
                            _buildSubItem('Report 2', () {}),
                            _buildSubItem('Report 3', () {}),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesProfile,
                    title: 'User Profile',
                    onTap: () {
                      // Get.off(() => UserProfileScreen());
                    },
                  ),
                  Gap(50),
                ],
              ),
            ),

            // ✅ Logout Button
            ListTile(
              leading: CommonImageView(
                imagePath: Assets.imagesLogoutNew,
                height: 32,
              ),
              title: TextWidget(
                text: 'Logout',
                size: 18,
                color: kredColor,
                weight: FontWeight.w500,
              ),
              onTap: () {
                // LogoutBottomSheet(context);
              },
            ),
            const Gap(20),
          ],
        ),
      ),
    );
  }

  // ✅ Header Section
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: AnimatedRow(
        children: [
          CommonImageView(
            imagePath: Assets.imagesChatAvatarMessage,
            height: 50,
          ),
          const Gap(12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              TextWidget(
                text: 'Christopher H.',
                size: 20,
                weight: FontWeight.w600,
                letterSpacing: 0.5,
                paddingBottom: 5,
              ),
              TextWidget(
                text: 'christop234@gmail.com',
                size: 14,
                letterSpacing: 0.3,
                weight: FontWeight.w400,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ✅ Standard Item
  Widget _buildItem({
    required String icon,
    required String title,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    return ListTile(
      splashColor: kPrimaryColor.withOpacity(0.1),

      leading: CommonImageView(imagePath: icon, height: 24),
      title: TextWidget(text: title, size: 14, weight: FontWeight.w600),
      trailing: trailing,
      onTap: onTap,
    );
  }

  // ✅ Expandable Section
  Widget _buildExpandableItem({
    required String icon,
    required String title,
    required List<Widget> children,
  }) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        splashColor: kPrimaryColor.withOpacity(0.1),

        leading: CommonImageView(imagePath: icon, height: 32),
        title: TextWidget(text: title, size: 14, weight: FontWeight.w600),
        trailing: Icon(
          isDisputesExpanded ? Icons.expand_less : Icons.expand_more,
          color: kBlack,
          size: 20,
        ),
        onExpansionChanged: (value) {
          setState(() => isDisputesExpanded = value);
        },
        childrenPadding: const EdgeInsets.only(left: 20, bottom: 8),
        children: children,
      ),
    );
  }

  // ✅ Sub-item for expandable menus
  Widget _buildSubItem(String title, VoidCallback onTap) {
    return Bounce(
      onTap: onTap,
      child: ListTile(
        splashColor: kPrimaryColor.withOpacity(0.1),
        dense: true,
        visualDensity: VisualDensity.compact,
        contentPadding: EdgeInsets.only(left: 24),
        title: TextWidget(
          text: title,
          size: 14,
          color: kBlack,
          weight: FontWeight.w400,
        ),
      ),
    );
  }
}
