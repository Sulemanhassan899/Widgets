// Your screen file (e.g., lib/views/screens/widgets_showcase_screen.dart)
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:widegts/config/theme/theme_controller.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/notifications/notifications.dart';
import 'package:widegts/views/widgets/bottom_sheet.dart';
import 'package:widegts/views/widgets/custom_animated_column.dart';
import 'package:widegts/views/widgets/custom_appbar.dart';
import 'package:widegts/views/widgets/custom_exercise_card.dart';
import 'package:widegts/views/widgets/custom_list_container.dart';
import 'package:widegts/views/widgets/custom_radio_tiile.dart';
import 'package:widegts/views/widgets/custom_tabs.dart';
import 'package:widegts/views/widgets/custome_card.dart';
import 'package:widegts/views/widgets/dasheddivider.dart';
import 'package:widegts/views/widgets/dialog.dart';
import 'package:widegts/views/widgets/drawer.dart';
import 'package:widegts/views/widgets/fliter_chips_custom.dart';
import 'package:widegts/views/widgets/glow_border.dart';
import 'package:widegts/views/widgets/gradient_dotted_border.dart';
import 'package:widegts/views/widgets/heart_toggle.dart';
import 'package:widegts/views/widgets/image_contianer.dart';
import 'package:widegts/views/widgets/linear_progressbar.dart';
import 'package:widegts/views/widgets/menu_option_widget.dart';
import 'package:widegts/views/widgets/my_bullet_point.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/online_status_toggle.dart';
import 'package:widegts/views/widgets/profile_row.dart';
import 'package:widegts/views/widgets/rating.dart';
import 'package:widegts/views/widgets/service_item_widget.dart';
import 'package:widegts/views/widgets/slide_to_act_widget.dart';
import 'package:widegts/views/widgets/step_progress_widget.dart';
import 'package:widegts/views/widgets/swipe_cards_widget.dart';
import 'package:widegts/views/widgets/tabs.dart';
import 'package:widegts/views/widgets/task_group.dart';
import 'package:widegts/views/widgets/text_widget.dart';
import 'package:widegts/views/widgets/title_row.dart';

class WidgetsShowSaseScreen2 extends StatefulWidget {
  const WidgetsShowSaseScreen2({super.key});

  @override
  State<WidgetsShowSaseScreen2> createState() => _WidgetsShowSaseScreen2State();
}

class _WidgetsShowSaseScreen2State extends State<WidgetsShowSaseScreen2> {
  final tc = Get.find<ThemeController>();
  final CalendarController calendarController =
      CalendarController(); // <-- ADD THIS

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int selectedValue = 1;
  String currentTab = "Home";
  final List<String> _tabs = ["Email address", "Phone Number"];
  int _selectedTabIndex = 0;
  final TextEditingController _firstController = TextEditingController();

  @override
  void initState() {
    super.initState();
    calendarController.displayDate = DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      // Auto-rebuild when theme changes
      builder:
          (controller) => Scaffold(
            drawer: const CustomDrawer(),
            key: _scaffoldKey,
            backgroundColor: Get.isDarkMode ? kbackgroundBlack : kbackground,
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(
                200,
              ), // Adjust height as needed
              child: CustomAppBar(
                showWelcomeText: true,
                showUserName: false,
                showMenuButton: true,
                showNotificationButton: true,
                showSearchField: true,
                showMapToggle: true,
                menuIcon: Assets.imagesArrowBack,

                centerUserInfo: true,
                welcomeText: "Demo Screen 2",

                onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),

                onNotificationTap: () => Get.to(() => NotificationScreen()),
                onMapToggleTap: () => print("Map toggle tapped"),
                onSearchChanged: (value) => print("Search: $value"),
              ),
            ),
            body: AnimatedListView(
              padding: const EdgeInsets.all(20),
              children: [
                TextWidget(
                  text: "Dialogs & Bottom Sheet Examples",
                  size: 18,
                  weight: FontWeight.w600,
                  color: Get.isDarkMode ? kWhite : kBlack,
                ),
                const Gap(16),

                // Button to show the Common Dialog
                MyButton(
                  buttonText: "Show Custom Dialog",
                  onTap: () {
                    CommonDialog.show(
                      context: context,
                      title: "Change Password",
                      subtitle: "Enter your current password first",
                      imagePath: Assets.imagesArrowDown,
                      textControllers: [
                        TextEditingController(),
                        TextEditingController(),
                        TextEditingController(),
                      ],
                      textFieldHints: [
                        "Current Password",
                        "New Password",
                        "Confirm Password",
                      ],
                      buttonText: "Change Password",
                      cancelButtonText: "Cancel",
                      onButtonTap: () => print("Password Changed"),
                    );
                  },
                ),

                const Gap(16),

                // Button to show the Common Bottom Sheet
                MyButton(
                  buttonText: "Show Full Bottom Sheet",
                  onTap: () {
                    CommonBottomSheet.show(
                      context: context,

                      // Bottom sheet layout
                      height: 600,
                      mainColor: kbackground,
                      topColor: kWhite,
                      handleHeight: 12,
                      borderRadius: BorderRadius.circular(32),

                      // Header content
                      title: "My Full Bottom Sheet",
                      subtitle: "All possible widgets are included",
                      imagePath: Assets.imagesEmailSend,

                      // Text Fields
                      textControllers: [
                        TextEditingController(),
                        TextEditingController(),
                      ],
                      textFieldHints: ["Enter Name", "Enter Email"],

                      // Dropdown
                      dropdownItems: ["Option 1", "Option 2", "Option 3"],
                      selectedDropdownValue: "Option 1",
                      onDropdownChanged: (value) => print("Selected: $value"),

                      // Custom children widgets
                      children: [
                        TextWidget(
                          text: "Additional Widget Here",
                          size: 16,
                          color: kBlack,
                        ),
                        const Gap(10),
                        MyButton(
                          buttonText: "Extra Button",
                          onTap: () => print("Extra Button Clicked"),
                        ),
                        Gap(20),
                      ],

                      // Button at the bottom
                      buttonText: "Submit",
                      onButtonTap: () => print("Submit Clicked"),
                      buttonRightIcon: "assets/icons/arrow_right.svg",
                      hasRightIcon: true,
                      buttonRadius: 28,
                      buttonColor: kPrimaryColor,
                      buttonFontColor: kWhite,
                    );
                  },
                ),
                const Gap(16),

                MyButton(
                  buttonText: "Show Full Bottom Sheet",
                  onTap: () {
                    CommonBottomSheet2.show(
                      context: context,

                      // Bottom sheet layout
                      height: 700,
                      mainColor: kbackground,
                      topColor: Colors.grey.shade200,
                      handleHeight: 12,
                      borderRadius: BorderRadius.circular(32),

                      // Header content
                      title: "My Full Bottom Sheet",
                      subtitle: "All possible widgets are included",
                      imagePath: Assets.imagesEmailSend,

                      // Text Fields
                      textControllers: [
                        TextEditingController(),
                        TextEditingController(),
                      ],
                      textFieldHints: ["Enter Name", "Enter Email"],

                      // Dropdown
                      dropdownItems: ["Option 1", "Option 2", "Option 3"],
                      selectedDropdownValue: "Option 1",
                      onDropdownChanged: (value) => print("Selected: $value"),

                      // Custom children widgets
                      children: [
                        TextWidget(
                          text: "Additional Widget Here",
                          size: 16,
                          color: kBlack,
                        ),
                        const Gap(10),
                        MyButton(
                          buttonText: "Extra Button",
                          onTap: () => print("Extra Button Clicked"),
                        ),
                        Gap(20),
                      ],

                      // Button at the bottom
                      buttonText: "Submit",
                      onButtonTap: () => print("Submit Clicked"),

                      hasRightIcon: true,
                      buttonRadius: 28,
                      buttonColor: kPrimaryColor,
                      buttonFontColor: kWhite,
                    );
                  },
                ),
                Gap(20),
                ExerciseCard(
                  imageUrl: Assets.imagesChatAvatar,
                  title: 'New',
                  description: 'This is example ',
                ),
                Gap(20),
                ListContiner(imageUrl: Assets.imagesApple),

                Row(
                  children: [
                    CustomRadioTile(
                      value: 1,
                      groupValue: selectedValue,
                      imagePath: Assets.imagesApple,
                      text: "Option 1",
                      onChanged: (v) => setState(() => selectedValue = v!),
                    ),
                    CustomRadioTile(
                      value: 1,
                      groupValue: selectedValue,
                      imagePath: Assets.imagesApple,
                      text: "Option 1",
                      onChanged: (v) => setState(() => selectedValue = v!),
                    ),
                  ],
                ),

                Gap(20),

                Row(
                  children: [
                    TabButton(
                      title: "Home",
                      iconPath: Assets.imagesHome,
                      selectedTab: currentTab,
                      onTap: () => setState(() => currentTab = "Home"),
                    ),
                    TabButton(
                      title: "Home",
                      iconPath: Assets.imagesHome,
                      selectedTab: currentTab,
                      onTap: () => setState(() => currentTab = "Home"),
                    ),
                    TabButton(
                      title: "Home",
                      iconPath: Assets.imagesHome,
                      selectedTab: currentTab,
                      onTap: () => setState(() => currentTab = "Home"),
                    ),
                  ],
                ),
                Gap(20),
                BusinessListingCard(
                  businessName: "Al-Rehman Store",
                  rating: 4.5,
                  reviewCount: 120,
                  businessType: "Grocery",
                  distance: "1.2 km",
                ),

                Gap(20),
                DashedDivider(height: 1, color: Colors.grey),

                Gap(20),
                Row(
                  children: [
                    FliterChipCutom(
                      img: Assets.imagesCamera,
                      text: "Filter",
                      isSelected: true,
                      onTap: () {},
                    ),
                    FliterChipCutom(
                      img: Assets.imagesCamera,
                      text: "Filter",
                      isSelected: true,
                      onTap: () {},
                    ),
                    FliterChipCutom(
                      img: Assets.imagesCamera,
                      text: "Filter",
                      isSelected: true,
                      onTap: () {},
                    ),
                  ],
                ),

                Gap(20),
                CustomProgressIndicator(value: 0.6),

                Gap(20),
                NeonCard(
                  intensity: 0.3,
                  glowSpread: 5.0,
                  borderRadius: 16,
                  child: Container(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      "Neon Card Content",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Gap(20),

                DottedGradientBorderContainer(
                  height: 120,
                  padding: EdgeInsets.all(20),
                  child: Text(
                    "Dotted Gradient Border",
                    style: TextStyle(color: Colors.white),
                  ),
                ),

                Gap(20),
                const HeartToggle(),

                Gap(20),
                ImageContainer(
                  color: Colors.grey.shade200,
                  imageUrl: Assets.imagesGlobal,
                  thumbnailUrl: null,
                  date: "23 Nov 2025",
                  size: "1.2 MB",
                  isVideo: false,
                  onCopyUrl: () {
                    print("Copy URL");
                  },
                  onShare: () {
                    print("Share");
                  },
                ),

                Gap(20),
                MenuOptionPainDairy(
                  title: "Pain Level",
                  title2: "Tap to update",
                  onTap: () {
                    print("Pain menu tapped");
                  },
                ),
              ],
            ),
          ),
    );
  }
}
