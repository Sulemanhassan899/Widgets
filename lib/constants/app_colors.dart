import 'package:flutter/material.dart';

//! ================= Main Colors =================
const kTransperentColor = Colors.transparent;
const kWhite = Color(0xFFFFFFFF);
const kWhite44 = Color(0x70FFFFFF);
const kWhite3 = Color(0xFFF4F4F4);
const kWhite2 = Color(0xFFAAAAAA);

const kBlack = Color(0xFF000000);
const kBlacklightColor = Color(0xff222222);
const klightblackColor = Color(0x80000000);
const kBlackBg = Color(0xff222222);
const kBlack300 = Color(0xFF151515);
const kBlack200 = Color(0xFF333333);
const kBlack150 = Color(0xFF666666);
const kBlack100 = Color(0xFF9D9D9D);
const kBlack50 = Color(0xFFD5D5D5);
const kBlack25 = Color(0xFFF8F8F8);

const kPrimaryColor = Color.fromARGB(255, 26, 214, 142); // Updated from file 2
const kPrimaryColor2 = Color(0xFFEE466A); // Updated from file 2
final kPrimaryColor3 = Color(0xFFFFA4A2);
final kPrimaryColor4 = Color(0xFFFD6F6C);
const kPrimaryColor5 = Color(0xFFF5423E);
const kPrimaryColor6 = Color(0xFFE53935);
final kPrimaryColor7 = Color(0xFFBE1B17);
const kPrimaryColor8 = Color(0xFF9D1A17);

const kSecondaryColor = Color(0xFF359CE6); // Updated
const kSecondaryColor2 = Color(0xFF0088FF);
const kSecondaryGreenColor = Color(0xFF34C759);
const kSecondaryPinkColor = Color(0xFFFF2D55);

final kOverLay = Color(0x80000000); // Updated
final KSectionBg = Color(0xFF2F2F2F);

//! ================= Text Colors =================
const kSubText = Color(0xFF848E99); // Updated
const kSubText2 = Color(0xFF757575); // Updated
const kSubText3 = Color(0xFF8A938E);
const kSubText4 = Color(0xFF89938D);
const kBlackText = Color(0xFF000000);
const kTextWhite = Color(0xFFFFFFFF);
const kPurpleText = Color(0xFF49243E);
const kGreyText = Color(0xff767676);

const kFontText = Color(0xFF1E293B);
const kFontText2 = Color(0xFFF8FAFC);
const kFontText3 = Color(0xFFF1F5F9);
const kFontText4 = Color(0xFFE2E8F0);
const kFontText5 = Color(0xFF94A3B8);
const kFontText6 = Color(0xFF64748B);
const kFontText7 = Color(0xFF475569);
const kFontText8 = Color(0xFF4F4F499);

//! ================= Solids =================
const kPurple2 = Color(0xFFA66FB5);
const kPurple = Color(0xFFAE0AC9);
const kredColor = Color(0xFFCF1B2B); // Updated from file 2
const kredColorLight = Color(0x5BFECDCA);
const kOrangeColor = Color(0xFFFF7F0E);
const kYellowColor = Color(0xFFF5BD4F);
const kYellowColorLight = Color(0x7FFEF0C7);
const kgreenColor = Color(0xFF2CA02C); // Updated
const kgreenColorLight = Color(0x2634C759);
const kBlue = Color(0xFF3285CD);
const kCyran = Color(0xFF6AE9E9);
const kPink = Color(0xFFBA2387);

//! ================= Greys =================
const kGreyColor = Color(0xff767676);
const kGreyColor2 = Color(0xffd8dadc);
const kGreyColor3 = Color(0xffBABBBE);
const kGreyColor4 = Color(0xff8D8D8D);
const kGreyColor5 = Color(0xffA1A1A1);
const kGreyColor6 = Color(0xFFEAEAEA);
const kGreylightColor = Color(0xffe3e3e3);
const klightGrey2 = Color(0x1F787878);
const kLinearProgressbgGreyColor = Color(0xFFE9E9E9);

//! ================= Background Colors =================
const kbackgroundSplash = Color(0xFF06021D);
const kbackground = Color(0xFFF4F4F4);
const kbackgroundBlack = Color.fromARGB(255, 0, 0, 0);
const kbackgroundpinput = Color(0xFFE9E8E8);

const kbackgroundContainer = Color(0xFFE6E7EA);
const kGreyContainerColor = Color(0xFFEBEBEB);
const kGreyContainerGreyColor = Color(0xFFE0E0E0);
const kGreyContainerGreyColor2 = Color(0xFFF5F5F5);
const kbackgroundBlueContainer = Color(0xFFEAF5FF);
const kbackgroundBlue2Container = Color(0xFF0B59A7);
const kGreyContainerGreenColor = Color(0x1908AD69);
const kContainerCyranColor = Color(0xFFE3FCFC);
const kContainerRedColor = Color(0xFFB70F0F);
const kContainerRedColor2 = Color(0xFFFEEEEE);
const kContainerYellowColor = Color(0xFFF5BD4F);
const kContainerYellowColor2 = Color(0xFFFCF6D4);

//! ================= Fields Colors =================
const kFeild = Color(0xFF1B1B1B);
const kStroke = Color(0xFF313131);

//! ================= Borders & Dividers =================
const kDividerColor = Color(0xFFE7E7E7);
const kDividerColor2 = Color(0xFFA4A4A6);
const kBorderColor = Color(0xFFE6E6E6);
const kBorderColor2 = Color(0xFFF6F6F6);
const kBorderColor3 = Color(0xFFC2C2C2);
const kGreyDividerColor = Color(0x33000000);
const kGreyborder = Color(0xffBCBCBC);
const kGreyborder2 = Color(0xffD0D5DD);
const kGreyborder3 = Color(0xffB7B7B7);

//! ================= Gradients =================
const kTexfeildGradeintColor = LinearGradient(
  colors: [Color(0xFF6A5ACD), Color(0xFF4169E1)],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

const kTexfeildGradeintColor2 = LinearGradient(
  begin: Alignment(1, 1.81),
  end: Alignment(-0.53, -0.72),
  colors: [Color(0xFF6431FA), Color(0xFFDEA0E3)],
);

const kContainerBackgroundGradeintColor = LinearGradient(
  colors: [Color(0xFFF6CACB), Color(0xFFF4F4F4)],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

const kContainerBackgroundGradeintColor2 = LinearGradient(
  colors: [Color(0xFFE4A12C), Color(0xFFFFD14C)],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);

const kChatBackgroundGradeintColor = LinearGradient(
  colors: [Color(0xFF6F3BD7), Color(0xFFB16CEA)],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);

const kButtonGradeintColor = LinearGradient(
  colors: [Color(0xFFFB6347), Color(0xFFEE466A)],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
