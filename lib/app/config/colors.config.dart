import 'package:flutter/material.dart';

class ColorsConfig {
  static const Color darkBlue = Color(0xFF0132A0);
  static const Color darkYellow = Color(0xFFFED141);

  static const Color transparent = Color.fromARGB(0, 0, 0, 0);
  static const Color primary = Color.fromARGB(255, 0, 141, 255);
  static const Color secondary = Color.fromARGB(255, 230, 244, 255);
  static const Color primaryText = Color.fromARGB(255, 0, 100, 181);
  static const Color focusBorder = Color.fromARGB(255, 87, 87, 87);
  static const Color inputBorder = Color.fromARGB(255, 240, 240, 240);
  static const Color white = Colors.white;
  static const Color black = Colors.black;

  static const Color lightBlue = Color.fromARGB(74, 135, 199, 248);
  static const Color lighterBlue = Color.fromARGB(255, 210, 241, 255);
  static const Color yellow = Color.fromARGB(188, 255, 201, 63);
  static const Color darkGreen = Color.fromARGB(255, 24, 114, 24);
  static const Color greyBg = Color.fromARGB(255, 250, 250, 250);
  static const Color greyBg5 = Color.fromARGB(255, 245, 245, 245);
  static const Color greyBg10 = Color.fromARGB(255, 235, 235, 235);
  static const Color mutatedForeground = Color.fromARGB(255, 110, 122, 131);
  static const Color red = Color.fromARGB(255, 255, 0, 0);
  static const Color normalGrey = Colors.grey;
  static const LinearGradient customGradient = LinearGradient(
    colors: [
      Color.fromRGBO(230, 244, 255, 1), // #E6F4FF
      Color.fromRGBO(138, 203, 255, 1), // #8ACBFF
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
