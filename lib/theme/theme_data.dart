import 'package:material_ui/material_ui.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    primarySwatch: Colors.blue,
    fontFamily: 'Google Sans Flex Bold',
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: const TextStyle(
          fontSize: 18,
          color: Colors.black,
          fontWeight: .bold,
          fontFamily: 'Google Sans Flex Bold',
        ),
        backgroundColor: Colors.deepOrange,
        shape: RoundedRectangleBorder(borderRadius: .circular(5)),
      ),
    ),
  );
}
