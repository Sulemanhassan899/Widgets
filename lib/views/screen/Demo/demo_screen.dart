// Your screen file (e.g., lib/views/screens/widgets_showcase_screen.dart)
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:widegts/config/theme/theme_controller.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/screen/notifications/notifications.dart';
import 'package:widegts/views/widgets/calendar_widget.dart';
import 'package:widegts/views/widgets/chose_role_contianer.dart';
import 'package:widegts/views/widgets/color_palette.dart';
import 'package:widegts/views/widgets/custom_animated_column.dart';
import 'package:widegts/views/widgets/custom_animated_two_text_column.dart';
import 'package:widegts/views/widgets/custom_animated_two_text_row.dart';
import 'package:widegts/views/widgets/custom_appbar.dart';
import 'package:widegts/views/widgets/custom_buttons.dart';
import 'package:widegts/views/widgets/custom_dropdown.dart';
import 'package:widegts/views/widgets/customswitch.dart';
import 'package:widegts/views/widgets/drawer.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/setting_switch.dart';
import 'package:widegts/views/widgets/text_widget.dart';

class WidgetsShowSaseScreen extends StatefulWidget {
  const WidgetsShowSaseScreen({super.key});

  @override
  State<WidgetsShowSaseScreen> createState() => _WidgetsShowSaseScreenState();
}

class _WidgetsShowSaseScreenState extends State<WidgetsShowSaseScreen> {
  final tc = Get.find<ThemeController>();
  final CalendarController calendarController =
      CalendarController(); // <-- ADD THIS

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _notificationsEnabled = true;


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
            backgroundColor: Get.isDarkMode ? kbackgroundBlack : kWhite,
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(
                200,
              ), // Adjust height as needed
              child: CustomAppBar(
                bgcolor: kbackground,
                showWelcomeText: true,
                showUserName: true,
                showMenuButton: true,
                showNotificationButton: true,
                showSearchField: true,
                showMapToggle: true,

                centerUserInfo: true,
                welcomeText: "Welcome Back!",
                userName: "Suleman Hassan",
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
                  text: "Demo of All widgets",
                  size: 34,
                  paddingTop: 20,
                  paddingBottom: 20,
                  paddingLeft: 20,
                  paddingRight: 20,
                  decoration: TextDecoration.underline,
                  decorationColor: kPurple,
                  maxLines: 5,
                  letterSpacing: 1,
                  lineHeight: 2,
                  weight: FontWeight.w600,
                  color: kPrimaryColor,
                ),

                const Gap(30),

                TextWidget(
                  text: "Theme Switch",
                  size: 22,
                  weight: FontWeight.w600,
                  color: kPrimaryColor,
                ),

                const Gap(20),

                // BEAUTIFUL CUSTOM THEME SWITCH (Only One!)
                Center(
                  child: CustomThemeSwitch(
                    lightModeText: "Light Mode",
                    darkModeText: "Dark Mode",
                    activeColor: const Color(
                      0xFF00D1B2,
                    ), // Teal when Light Mode is ON
                    inactiveColor: Colors.grey.shade600,
                    trackColorLight: Colors.grey.shade200,
                    trackColorDark: Colors.grey.shade800,
                    width: 500,
                    height: 60,
                  ),
                ),

                const Gap(12),

                // Live status text below the switch
                Obx(() {
                  final themeController = Get.find<ThemeController>();
                  final isLightMode = themeController.theme == ThemeMode.light;

                  return TextWidget(
                    text:
                        isLightMode ? "Light Mode Active" : "Dark Mode Active",
                    size: 14,
                    weight: FontWeight.w500,
                    color: Get.isDarkMode ? Colors.white70 : Colors.black54,
                  );
                }),

                const Gap(40),

                SwitchSettingItem(
                  title: "Enable Notifications",
                  value: _notificationsEnabled,
                  onChanged: (bool newValue) {
                    setState(() {
                      _notificationsEnabled = newValue;
                    });
                  },
                  activeColor: Colors.purple,
                  activeTrackColor: Colors.purple.withOpacity(0.5),
                  thumbColor: Colors.white,
                  titleColor: Colors.deepPurple,
                ),
                const Gap(40),
                MyButton(
                  buttonText: "Continue with Email",
                  onTap: () => print("Continue tapped"),
                  hasicon: true,
                  choiceIcon: Assets.imagesFlag,
                  isleft: true,
                ),
                const Gap(16),
                MyGradientButton(
                  buttonText: "Get Started",
                  onTap: () => print("Get Started"),
                  hasgrad: true,
                  gradient: const LinearGradient(
                    colors: [Color(0xff00C9FF), Color(0xff92FE9D)],
                  ),
                  radius: 12,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
                const Gap(30),
                MyBorderButton(
                  buttonText: "Sign Up Free",
                  onTap: () => print("Sign Up Free"),
                  outlineColor: kPrimaryColor,
                  radius: 10,
                  fontSize: 16,
                  fontColor: kbackgroundBlack,
                  fontWeight: FontWeight.w600,
                ),
                const Gap(16),

                const TextWidget(
                  text: "Or continue with",
                  size: 14,
                  color: kbackgroundBlack,
                  weight: FontWeight.w500,
                ),
                const Gap(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: AuthButtons(
                        img: Assets.imagesFlag,
                        onTap: () => print("Google Login"),
                      ),
                    ),
                    const Gap(16),
                    Expanded(
                      child: AuthButtons(
                        img: Assets.imagesFlag,
                        onTap: () => print("Apple Login"),
                      ),
                    ),
                    const Gap(16),
                    Expanded(
                      child: AuthButtons(
                        img: Assets.imagesFlag,
                        onTap: () => print("Facebook Login"),
                      ),
                    ),
                  ],
                ),
                const Gap(40),
                MyButton(
                  buttonText: "Submit (Disabled)",
                  onTap: () {},
                  isactive: false,
                  backgroundColor: Colors.grey,
                ),
                const Gap(20),
                MyButton(
                  buttonText: "Next",
                  onTap: () => print("Next"),
                  hasiconRight: true,
                  choiceIcon: Assets.imagesArrowRight,
                  backgroundColor: kPrimaryColor.withOpacity(0.9),
                  radius: 30,
                  width: 140,
                ),
                const Gap(30),

                TextWidget(
                  text: "Custom Calendar",
                  size: 18,
                  weight: FontWeight.w600,
                  color: Get.isDarkMode ? kWhite : kBlack,
                ),
                const Gap(16),

                CustomCalendarWidget(
                  calendarController: calendarController,
                  onTap: (details) {
                    if (details.date != null) {
                      calendarController.selectedDate = details.date;
                      setState(() {}); // refresh UI on date select

                      print("Selected date: ${details.date}");
                    }
                  },
                ),
                const Gap(40),
                // Inside AnimatedListView children: [ ... ]
                const Gap(40),
                TextWidget(
                  text: "Choose Role Examples",
                  size: 18,
                  weight: FontWeight.w600,
                  color: Get.isDarkMode ? kWhite : kBlack,
                ),
                const Gap(16),

                // Example 1: ChooseRoleContainer
                ChooseRoleContainer(
                  title: "Start as Rider",
                  image: Assets.imagesFlag, // replace with your image asset
                  hasColor: true,
                  ontap: () => print("Rider tapped"),
                ),
                const Gap(16),

                ChooseRoleContainer(
                  title: "Start as Driver",
                  image: Assets.imagesFlag,
                  ontap: () => print("Driver tapped"),
                ),
                const Gap(30),

                TextWidget(
                  text: "Choose Ride Examples",
                  size: 18,
                  weight: FontWeight.w600,
                  color: Get.isDarkMode ? kWhite : kBlack,
                ),
                const Gap(16),

                // Example 2: ChooseRideContainer
                ChooseRideContainer(
                  title: "Ride Option 1",
                  image: Assets.imagesFlag,
                  hasColor: true,
                  ontap: () => print("Ride Option 1 tapped"),
                ),
                const Gap(16),

                ChooseRideContainer2(
                  title: "Ride Option 2",
                  image: Assets.imagesFlag,
                  ontap: () => print("Ride Option 2 tapped"),
                ),
                const Gap(40), const Gap(40),
                TextWidget(
                  text: "Color Palette Example",
                  size: 18,
                  weight: FontWeight.w600,
                  color: Get.isDarkMode ? kWhite : kBlack,
                ),
                const Gap(16),

                // ColorPaletteWidget
                ColorPaletteWidget(
                  colors: [
                    Colors.red,
                    Colors.green,
                    Colors.blue,
                    Colors.yellow,
                    Colors.orange,
                    Colors.purple,
                    Colors.cyan,
                    Colors.pink,
                    Colors.teal,
                    Colors.lime,
                    Colors.indigo,
                    Colors.amber,
                  ],
                ),
                const Gap(30),

                TextWidget(
                  text: "Two Text Animated Column",
                  size: 18,
                  weight: FontWeight.w600,
                  color: Get.isDarkMode ? kWhite : kBlack,
                ),
                const Gap(16),

                // TwoTextAnimatedColumn
                TwoTextAnimatedColumn(
                  text1: "Hello",
                  text2: "World",
                  text1Color: kPrimaryColor,
                  text2Color: Colors.orange,
                  spacing: 8,
                  animationDuration: 800,
                ),
                const Gap(30),

                TextWidget(
                  text: "Two Text Animated Row",
                  size: 18,
                  weight: FontWeight.w600,
                  color: Get.isDarkMode ? kWhite : kBlack,
                ),
                const Gap(16),

                // TwoTextAnimatedRow
                TwoTextAnimatedRow(
                  text1: "Row Text 1",
                  text2: "Row Text 2",
                  text1Color: kPrimaryColor,
                  text2Color: Colors.orange,
                  spacing: 8,
                  animationDuration: 800,
                ),
                const Gap(30),

                TextWidget(
                  text: "Change Images Example",
                  size: 18,
                  weight: FontWeight.w600,
                  color: Get.isDarkMode ? kWhite : kBlack,
                ),
                const Gap(16),

                // ChangeIngImages
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ChangeIngImages(
                      label: "Option 1",
                      isPressed: true,
                      pressedImage: Assets.imagesFlag,
                      unpressedImage: Assets.imagesArrowRight,
                      onPressed: () => print("Option 1 pressed"),
                    ),
                    ChangeIngImages(
                      label: "Option 2",
                      isPressed: false,
                      pressedImage: Assets.imagesFlag,
                      unpressedImage: Assets.imagesArrowRight,
                      onPressed: () => print("Option 2 pressed"),
                    ),
                  ],
                ),
                const Gap(30),

                TextWidget(
                  text: "Custom DropDown Example",
                  size: 18,
                  weight: FontWeight.w600,
                  color: Get.isDarkMode ? kWhite : kBlack,
                ),
                const Gap(16),

                // CustomDropDown
                CustomDropDown(
                  hint: "Select Item",
                  items: ["One", "Two", "Three"],
                  selectedValue: "One",
                  onChanged: (val) => print("Selected: $val"),
                ),
                const Gap(16),

                // CustomDropDown2
                CustomDropDown2(
                  hint: "Select Item 2",
                  items: ["A", "B", "C"],
                  selectedValue: "B",
                  onChanged: (val) => print("Selected: $val"),
                ),
                const Gap(40),

                // Inside your AnimatedListView children in WidgetsShowSaseScreen
              ],
            ),
          ),
    );
  }
}
