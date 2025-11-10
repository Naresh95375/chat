import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Colors
const Color appColor = Color(0xff9457EB);
const Color activeColor = Color(0xff5730fd);
const Color inactiveColor = Color(0xffa7a09f);
const Color backGroundColor = Colors.black12;

/// TextStyles using Google Fonts
TextStyle headingStyle({
  double fontSize = 20,
  Color color = Colors.white,
  FontWeight fontWeight = FontWeight.bold,
}) {
  return GoogleFonts.poppins(
    fontSize: fontSize,
    color: color,
    fontWeight: fontWeight,
  );
}

TextStyle subTitleStyle({
  double fontSize = 14,
  Color color = Colors.grey,
  FontWeight fontWeight = FontWeight.normal,
}) {
  return GoogleFonts.poppins(
    fontSize: fontSize,
    color: color,
    fontWeight: fontWeight,
  );
}
