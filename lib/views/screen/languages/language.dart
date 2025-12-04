import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/constants/app_sizes.dart';
import 'package:widegts/constants/instances.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/user_pref/user_prefrences.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';
import 'package:widegts/views/widgets/my_button.dart';
import 'package:widegts/views/widgets/text_widget.dart';

class LanguageSelectionScreen extends StatefulWidget {
  @override
  _LanguageSelectionScreenState createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String _selectedLanguage = 'English'; // Default selected language
  final List<String> languagesList = [
    'English',
    'Chinese',
    'German',
    'Spanish',
    'Chinese Traditional',
    'French',
    'Simplified Chinese',
    'Russian',
    'Korean',
  ];

  @override
  void initState() {
    super.initState();
    getLanguageIndex();
  }

  void getLanguageIndex() async {
    languageController.currentIndex.value =
        await UserSimplePreferences.getLanguageIndex() ?? 0;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground, // Background color
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: CommonImageView(
              imagePath: Assets.imagesBackArrowAppbar,
              height: 32,
            ),
          ),
        ),
        centerTitle: true,
        title: TextWidget(
          text: "Change Language",
          size: 16,
          weight: FontWeight.w600,
          color: kBlack,
        ),
      ),
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: ListView(
                physics: BouncingScrollPhysics(),
                children: [
                  TextWidget(
                    text: "Change App Language",
                    size: 20,
                    paddingBottom: 15,
                    weight: FontWeight.w600,
                    color: kBlack,
                    textAlign: TextAlign.start,
                  ),
                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: languagesList.length,
                    itemBuilder: (context, index) {
                      final language = languagesList[index];
                      final isSelected = _selectedLanguage == language;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedLanguage = language;
                          });
                        },
                        child: Container(
                          height: 50,
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(12),
                            gradient:
                                isSelected ? kTexfeildGradeintColor : null,
                            color: isSelected ? null : kWhite,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Theme(
                                data: Theme.of(context).copyWith(
                                  unselectedWidgetColor:
                                      kWhite, // Border color when unselected
                                ),
                                child: Radio<String>(
                                  value: language,
                                  groupValue: _selectedLanguage,
                                  activeColor: kWhite,
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedLanguage = value!;
                                    });
                                  },
                                ),
                              ),
                              TextWidget(
                                text: language,
                                size: 13,
                                weight: FontWeight.w500,
                                color: kBlack,
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            MyGradientButton(
              buttonText: "Save",
              onTap: () {
                final selectedIndex = languagesList.indexOf(_selectedLanguage);
                languageController.onLanguageChanged(
                  _selectedLanguage,
                  selectedIndex,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
