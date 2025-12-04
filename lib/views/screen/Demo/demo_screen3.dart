// Your screen file (e.g., lib/views/screens/widgets_showcase_screen.dart)
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:widegts/config/theme/theme_controller.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/notifications/notifications.dart';
import 'package:widegts/views/widgets/custom_animated_column.dart';
import 'package:widegts/views/widgets/custom_appbar.dart';
import 'package:widegts/views/widgets/drawer.dart';
import 'package:widegts/views/widgets/glow_border.dart';
import 'package:widegts/views/widgets/my_bullet_point.dart';
import 'package:widegts/views/widgets/online_status_toggle.dart';
import 'package:widegts/views/widgets/profile_row.dart';
import 'package:widegts/views/widgets/rating.dart';
import 'package:widegts/views/widgets/service_item_widget.dart';
import 'package:widegts/views/widgets/slide_to_act_widget.dart';
import 'package:widegts/views/widgets/step_progress_widget.dart';
import 'package:widegts/views/widgets/swipe_cards_widget.dart';
import 'package:widegts/views/widgets/tabs.dart';
import 'package:widegts/views/widgets/task_group.dart';
import 'package:widegts/views/widgets/title_row.dart';

class WidgetsShowSaseScreen3 extends StatefulWidget {
  const WidgetsShowSaseScreen3({super.key});

  @override
  State<WidgetsShowSaseScreen3> createState() => _WidgetsShowSaseScreen3State();
}

class _WidgetsShowSaseScreen3State extends State<WidgetsShowSaseScreen3> {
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
                welcomeText: "Demo Screen 3",

                onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),

                onNotificationTap: () => Get.to(() => NotificationScreen()),
                onMapToggleTap: () => print("Map toggle tapped"),
                onSearchChanged: (value) => print("Search: $value"),
              ),
            ),
            body: AnimatedListView(
              padding: const EdgeInsets.all(20),
              children: [
                MyBullet(point: "This is a bullet point example."),
                MyBullet(point: "This is a bullet point example."),
                MyBullet(point: "This is a bullet point example."),
                MyBullet(point: "This is a bullet point example."),
                MyBullet(point: "This is a bullet point example."),

                Gap(20),
                NeonCard(
                  child: Container(
                    padding: EdgeInsets.all(20),
                    child: Text("Simple Neon Card"),
                  ),
                  intensity: 1,
                  glowSpread: 4.0,
                ),

                Gap(20),
                CustomTabSelector(
                  tabs: _tabs,
                  selectedIndex: _selectedTabIndex,
                  onTabSelected: (index) {
                    setState(() {
                      _selectedTabIndex = index;
                      _firstController.clear();
                    });
                  },
                ),

                Gap(20),
                ProfileMenuItem(
                  title: "Account Settings",
                  icon: Assets.imagesProfile,
                  icon2: Assets.imagesArrowRight,
                  ontap: () {
                    print("Profile menu tapped");
                  },
                ),

                Gap(20),
                Rating(
                  ratingText: "Excellent",
                  progressValue: 0.85,
                  percentageText: "85%",
                ),
                Rating(
                  ratingText: "Excellent",
                  progressValue: 0.85,
                  percentageText: "85%",
                ),
                Rating(
                  ratingText: "Excellent",
                  progressValue: 0.85,
                  percentageText: "85%",
                ),

                Gap(20),
                ServiceItemWidget(
                  imagePath: Assets.imagesHome,
                  title: "Home",
                  backgroundColor: Colors.white,
                  textColor: kPrimaryColor,
                  imageHeight: 30,
                  fontSize: 12,
                  onTap: () {},
                ),

                Gap(20),
                ServiceItemWidget2(
                  imagePath: Assets.imagesHome,
                  title: "Profile",
                  backgroundColor: Colors.white,
                  textColor: kPrimaryColor,
                  imageHeight: 26,
                  fontSize: 11,
                  onTap: () {},
                ),

                Gap(20),
                SlideToActWidget(
                  startImagePath: Assets.imagesChatAvatarMessage,
                  forwardIconPath: Assets.imagesArrowRight,
                  gradientColors: [Colors.white, Colors.blueAccent],
                  onSubmit: () {
                    // your action
                  },
                ),

                Gap(20),
                StepProgressWidget(
                  onDropOffReached: () {
                    // When drop-off completes
                  },
                ),
                Gap(20),
                SizedBox(
                  height: 500,
                  child: SwipeCardsWidget(
                    images: [
                      Assets.imagesSwipingCard,
                      Assets.imagesSwipingCard,
                      Assets.imagesSwipingCard,
                      Assets.imagesSwipingCard,
                    ],
                    names: ["Ali", "Ali", "Ali", "Ali"],
                    jobs: ["Designer", "Designer", "Designer", "Designer"],
                    locations: [
                      "Islamabad",
                      "Islamabad",
                      "Islamabad",
                      "Islamabad",
                    ],
                    onLike: (name) {},
                    onNope: (name) {},
                    onStackFinished: () {},
                  ),
                ),
                Gap(20),
                SwipeableTabSelector(
                  options: ["Day", "Week", "Month"],
                  initialIndex: 0,
                  onChanged: (index) {
                    // tab changed
                  },
                ),
                Gap(20),
                TaskGroup(
                  title: "Completed",
                  title2: "80%",
                  title3: "Tasks",
                  progress: 0.8,
                  color: kPrimaryColor,
                ),

                Gap(20),
                TitleRow(
                  title: "New Jobs",
                  img: Assets.imagesChatAvatarMessage,
                  hasseeall: true,
                  ontap: () {
                    // See all clicked
                  },
                ),
                Gap(20),
              ],
            ),
          ),
    );
  }
}
