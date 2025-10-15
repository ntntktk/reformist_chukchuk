import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String themeKey = 'theme';

final themeProvider = ChangeNotifierProvider((ref) => ThemeProviderState());

const TextTheme pretendardTextTheme = TextTheme(
  displayLarge: TextStyle(
      fontSize: 56,
      fontWeight: FontWeight.bold,
      height: 1.286,
      letterSpacing: -0.0319,
      fontFamily: 'Pretendard'),
  displayMedium: TextStyle(
      fontSize: 40,
      fontWeight: FontWeight.w700,
      height: 1.3,
      letterSpacing: -0.0282,
      fontFamily: 'Pretendard'),
  titleLarge: TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.w700,
      height: 1.334,
      letterSpacing: -0.027,
      fontFamily: 'Pretendard'),
  titleMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w600,
      height: 1.358,
      letterSpacing: -0.0236,
      fontFamily: 'Pretendard'),
  titleSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      height: 1.334,
      letterSpacing: -0.023,
      fontFamily: 'Pretendard'),
  headlineLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w500,
      height: 1.364,
      letterSpacing: -0.0194,
      fontFamily: 'Pretendard'),
  headlineMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      height: 1.4,
      letterSpacing: -0.012,
      fontFamily: 'Pretendard'),
  headlineSmall: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      height: 1.445,
      letterSpacing: -0.002,
      fontFamily: 'Pretendard'),
  bodyLarge: TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w500,
      // FontWeight.w600,
      //  FontWeight.w400,
      height: 1.412,
      letterSpacing: 0,
      fontFamily: 'Pretendard'),
  bodyMedium: TextStyle(
      fontSize: 16,
      color: Color(0xff0B0C0F),
      fontWeight: FontWeight.w500,
      // FontWeight.w600,
      // FontWeight.w400,
      height: 1.625,
      letterSpacing: 0.0057,
      fontFamily: 'Pretendard'),
  bodySmall: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      height: 1.625,
      letterSpacing: 0.006,
      fontFamily: 'Pretendard'),
  labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      // FontWeight.w600,
      // FontWeight.w400,
      height: 1.429,
      letterSpacing: 0.0145,
      fontFamily: 'Pretendard'),
  labelMedium: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      height: 1.385,
      letterSpacing: 0.0194,
      fontFamily: 'Pretendard'),
  labelSmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.334,
      letterSpacing: 0.025,
      fontFamily: 'Pretendard'),
  // caption: TextStyle(fontSize: 11, fontWeight: FontWeight.w400, height: 1.273, letterSpacing: 0.031, fontFamily: 'Pretendard'),
);

class ThemeProviderState extends ChangeNotifier {
  bool isDarkMode = false;
  String fontFamily = 'Pretendard';

  // ✅ Primary & Secondary Colors
  Color primaryColor = const Color(0xff1D4EF0); // chukchuk Blue
  Color blue50 = const Color(0xffF4F5FF); // chukchuk Blue
  Color blue100 = const Color(0xffc7cbfb); // chukchuk Blue
  Color blue200 = const Color(0xff9FA9F9); // chukchuk Blue
  Color blue300 = const Color(0xff7487F7); // chukchuk Blue
  Color blue400 = const Color(0xff4F6BF5); // chukchuk Blue
  Color blue500 = const Color(0xff1D4EF0); // chukchuk Blue
  Color blue600 = const Color(0xff1645E4); // chukchuk Blue
  Color blue700 = const Color(0xff003AD8); // chukchuk Blue
  Color blue800 = const Color(0xff002ECD); // chukchuk Blue
  Color blue900 = const Color(0xff0013BC); // chukchuk Blue
  // Color primary100 = const Color(0xffc7cbfb); // chukchuk Green
  // Color primary200 = const Color(0xff9FA9F9); // chukchuk Green
  // Color primary300 = const Color(0xff7487F7); // chukchuk Green

  Color primaryBgColor = Color(0xffEDF1FF); // chukchuk Light Blue
  Color secondaryColor = const Color(0xff76FA9C); // chukchuk Green
  Color secondary100 = const Color(0xffD0FEDC); // chukchuk Green
  Color secondary200 = const Color(0xffB1FFC6); // chukchuk Green
  Color secondary300 = const Color(0xff8FFEAE); // chukchuk Green

  // ✅ Background & Text Colors
  Color backgroundColor = const Color(0xffEDF1FF); // 연한 블루 배경
  Color textColor = Colors.black;
  Color buttonColor = const Color(0xff1D4EF0);

  // ✅ Alert Color
  Color alertColor = const Color(0xffFF3D55);

  Color iconColor = Color(0xff8E8E93);
  Color greyBgColor = Color(0xffF1F1F1);
  Color greyColor = Color(0xff8E8E93);

  // ✅ Gray Scale Colors
  Color whiteColor = Colors.white;
  Color blackColor = Colors.black;
  Color gray100 = const Color(0xffEDF0F3);
  Color gray200 = const Color(0xffC2C5D5);
  Color gray300 = const Color(0xffB4B4B7);
  Color gray400 = const Color(0xff939699);
  Color gray500 = const Color(0xff727B7B);
  Color gray600 = const Color(0xff575A5D);
  Color gray700 = const Color(0xff393C3F);
  Color gray800 = const Color(0xff1B1E21);
  Color gray900 = const Color(0xff0B0E0F);

  ThemeProviderState() {
    getCurrectTheme();
  }

  getCurrectTheme() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode = prefs.getBool(themeKey) ?? false;
    fontFamily = prefs.getString('fontFamily') ?? 'Pretendard';
    _updateColorPalette();
    notifyListeners();
  }

  changeTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(themeKey, value);
    isDarkMode = value;
    _updateColorPalette();
    notifyListeners();
  }

  changePrimaryColor(Color color) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('primaryColor', color.value);
    primaryColor = color;
    notifyListeners();
  }

  changeFontFamily(String font) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('fontFamily', font);
    fontFamily = font;
    notifyListeners();
  }

  setCustomFont(String font) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('fontFamily', font);
    fontFamily = font;
    notifyListeners();
  }

  void _updateColorPalette() {
    if (isDarkMode) {
      primaryColor = const Color(0xff003AD8); // Dark Mode Primary Blue
      secondaryColor = const Color(0xff76FA9C); // 유지
      backgroundColor = const Color(0xff1B1E21); // Dark Mode 배경
      textColor = Colors.white;
      buttonColor = const Color(0xff003AD8);
    } else {
      primaryColor = const Color(0xff1D4EF0); // Light Mode Primary Blue
      secondaryColor = const Color(0xff76FA9C);
      backgroundColor = const Color(0xffEDF1FF);
      textColor = Colors.black;
      buttonColor = const Color(0xff1D4EF0);
    }
  }
}

// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// const String themeKey = 'theme';

// final themeProvider = ChangeNotifierProvider((ref) => ThemeProviderState());

// class ThemeProviderState extends ChangeNotifier {
//   bool isDarkMode = false;
//   Color primaryColor = Color(0xff1D4EF0);
//   Color primaryBgColor = Color(0xffEDF1FF);
//   String fontFamily = 'Roboto';

//   // 다양한 색상 팔레트 정의
//   Color secondaryColor = Color(0xffD7F4DF);

//   Color whiteColor = Colors.white;
//   Color blackColor = Colors.black;
//   Color greyColor = Color(0xff8E8E93);
//   Color iconColor = Color(0xff8E8E93);
//   Color greyBgColor = Color(0xffF1F1F1);
//   Color backgroundColor = Colors.white;
//   Color textColor = Colors.black;
//   Color buttonColor = Colors.blue;

//   ThemeProviderState() {
//     getCurrectTheme();
//   }

//   getCurrectTheme() async {
//     final prefs = await SharedPreferences.getInstance();
//     isDarkMode = prefs.getBool(themeKey) ?? false;
//     // primaryColor = Color(prefs.getInt('primaryColor') ?? Colors.blue.value);
//     _updateColorPalette();
//     fontFamily = prefs.getString('fontFamily') ?? 'Roboto';
//     notifyListeners();
//   }

//   changeTheme(bool value) async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setBool(themeKey, value);
//     isDarkMode = value;
//     _updateColorPalette();
//     notifyListeners();
//   }

//   changePrimaryColor(Color color) async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setInt('primaryColor', color.value);
//     primaryColor = color;
//     notifyListeners();
//   }

//   changeFontFamily(String font) async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setString('fontFamily', font);
//     fontFamily = font;
//     notifyListeners();
//   }

//   setCustomFont(String font) async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setString('fontFamily', font);
//     fontFamily = font;
//     notifyListeners();
//   }

//   void _updateColorPalette() {
//     if (isDarkMode) {
//       primaryColor = Colors.deepOrange;
//       secondaryColor = Colors.amber;
//       backgroundColor = Colors.black;
//       textColor = Colors.white;
//       buttonColor = Colors.deepOrange;
//     } else {
//       primaryColor = Colors.blueAccent;
//       secondaryColor = Colors.orangeAccent;
//       backgroundColor = Colors.white;
//       textColor = Colors.black;
//       buttonColor = Colors.blue;
//     }
//   }
// }

// import 'package:flutter/foundation.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// const String themeKey = 'theme';
// final themeProvider = ChangeNotifierProvider((ref) => ThemeProviderState());

// class ThemeProviderState extends ChangeNotifier {
//   bool isDarkMode = false;

//   ThemeProviderState() {
//     getCurrectTheme();
//   }

//   getCurrectTheme() async {
//     final prefs = await SharedPreferences.getInstance();
//     isDarkMode = prefs.getBool(themeKey) ?? false;
//     notifyListeners();
//   }

//   changeTheme(bool value) async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setBool(themeKey, value);
//     isDarkMode = value;
//     notifyListeners();
//   }
// }
