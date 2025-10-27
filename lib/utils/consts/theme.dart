import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Themes extends ChangeNotifier {
  static final ThemeData _lightModeTajawal = ThemeData(
    fontFamily: 'rubik',
    brightness: Brightness.light,
    bottomSheetTheme: BottomSheetThemeData(
      dragHandleColor: Colors.grey.shade300,
    ),

    colorScheme: ColorScheme.light(
      secondary: Color(0xFF004E89),
      surface: Colors.grey.shade50, //app bar color
    )
  );

  static final ThemeData _darkModeTajawal = ThemeData(
    fontFamily: 'rubik',
    brightness: Brightness.dark,
    bottomSheetTheme: BottomSheetThemeData(
      dragHandleColor: Colors.grey.shade300,
    ),
    colorScheme: ColorScheme.dark(
      secondary: Colors.white,
      primary: Color(0xFF173e72),
      tertiary: Colors.grey.shade200,
      surface: Colors.grey.shade900,
      onPrimary: Colors.grey.shade800,
    ),
  );


  static ThemeData getMode(BuildContext context) {
    // if (Provider.of<SettingsViewModel>(context, listen: false).getMode()) {
    //   return _darkModeTajawal;
    // } else {
      return _lightModeTajawal;
    // }
  }
}
