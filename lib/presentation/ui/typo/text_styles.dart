import 'package:flutter/material.dart';
import 'package:hbsalon/presentation/ui/color/hb_color.dart';
import 'package:hbsalon/presentation/ui/typo/font_info.dart';

class HbTypos {
  /// Home text styles
  static TextStyle subTitle = TextStyle(
    fontFamily: FontInfo.maruburi.fontFamily,
    fontSize: 20.0,
    fontWeight: FontWeight.w400,
  );
  static TextStyle title = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontSize: 120.0,
    fontWeight: FontWeight.w300,
  );

  /// camera screen
  static TextStyle cameraTextBtn = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    color: Colors.white,
    fontSize: 17.0,
    fontWeight: FontWeight.w400,
    shadows: [Shadow(color: Colors.black.withOpacity(0.7), blurRadius: 5.0)],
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

  /// Btn text style
  static TextStyle btnSmallText = TextStyle(
    fontFamily: FontInfo.pretend.fontFamily,
    fontSize: 17.0,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  );
}
