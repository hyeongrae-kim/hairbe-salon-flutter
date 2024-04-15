import 'package:flutter/material.dart';
import 'package:hbsalon/presentation/ui/typo/font_info.dart';

class HbTypos {
  static TextStyle homeTitle = TextStyle(
    fontFamily: FontInfo.libreCaslon.fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 80.0,
  );

  static TextStyle homeSubTitle = TextStyle(
    fontFamily: FontInfo.maruburi.fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 20.0,
  );

  static TextStyle switchText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 8.0,
  );

  static TextStyle screenGuideText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontWeight: FontWeight.w300,
    fontSize: 30.0,
  );

  static TextStyle dialogText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 18.0,
  );

  static TextStyle buttonText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontSize: 15.0,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );

  static TextStyle guideDialogText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontSize: 24.0,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  );
}
