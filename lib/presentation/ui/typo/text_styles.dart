import 'package:flutter/material.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/typo/font_info.dart';

class HbTypos {
  /// Home text styles
  static TextStyle homeOneLineTitle = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    // fontFamily: FontInfo.libreCaslon.fontFamily,
    fontWeight: FontWeight.w700,
    // fontSize: 120.0,
    fontSize: 80.0,
    color: HbColor.midGrey,
  );
  static TextStyle homeTwoLineTitle = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    // fontFamily: FontInfo.libreCaslon.fontFamily,
    fontWeight: FontWeight.w700,
    height: 0,
    fontSize: 80.0,
    color: HbColor.midGrey,
  );
  static TextStyle homeSubTitle = TextStyle(
    fontFamily: FontInfo.maruburi.fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 20.0,
    color: HbColor.lightGrey,
  );
  static TextStyle homeButtonTitle = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 40.0,
  );
  static TextStyle homeButtonSubTitle = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontWeight: FontWeight.w300,
    fontSize: 20.0,
  );
  static TextStyle homeSmallBtnTitle = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 25.0,
  );
  static TextStyle homeSmallBtnSubTitle = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 15.0,
  );
  static TextStyle switchText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 13.0,
    color: Colors.black,
  );

  /// Tab bar styles
  static TextStyle tabBarSelected = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontSize: 20.0,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );
  static TextStyle tabBarUnselected = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontSize: 20.0,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );

  /// Paragraph styles(Markdown)
  static TextStyle paragraphText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontSize: 15.0,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );
  static TextStyle paragraphBoldText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontSize: 15.0,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );
  static TextStyle paragraphMiddleDotText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontSize: 20.0,
    fontWeight: FontWeight.w700,
    color: Colors.black,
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
    color: Colors.black,
  );

  static TextStyle guideDialogText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontSize: 24.0,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  );
}
