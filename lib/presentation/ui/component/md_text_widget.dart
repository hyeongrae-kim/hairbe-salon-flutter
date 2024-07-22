import 'package:flutter/material.dart';
import 'package:hbsalon/presentation/ui/typo/text_styles.dart';

class MdTextWidget extends StatelessWidget {
  final String paragraph;

  const MdTextWidget({
    required this.paragraph,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.start,
      maxLines: 10,
      text: TextSpan(children: renderParagraph()),
    );
  }

  List<TextSpan> renderParagraph() {
    List<TextSpan> result = [];
    String normalText = '';
    for (int idx = 0; idx < paragraph.length; idx++) {
      if (paragraph[idx] == '-') {
        // 중간점
        if (normalText.isNotEmpty) {
          result.add(TextSpan(text: normalText, style: HbTypos.paragraphText));
          normalText = '';
        }
        result.add(TextSpan(text: '·', style: HbTypos.paragraphMiddleDotText));
      } else if (idx + 1 < paragraph.length && paragraph[idx] + paragraph[idx + 1] == '**') {
        // 볼드체
        if (normalText.isNotEmpty) {
          result.add(TextSpan(text: normalText, style: HbTypos.paragraphText));
          normalText = '';
        }
        String boldText = '';
        idx += 2;
        while (paragraph[idx] + paragraph[idx + 1] != '**') {
          boldText += paragraph[idx];
          idx += 1;
        }
        result.add(TextSpan(text: boldText, style: HbTypos.paragraphBoldText));
        if (idx + 2 < paragraph.length) {
          idx += 2;
        } else {
          idx += 1;
        }
      } else {
        normalText += paragraph[idx];
      }
    }

    if (normalText.isNotEmpty) {
      result.add(TextSpan(text: normalText, style: HbTypos.paragraphText));
      normalText = '';
    }

    return result;
  }
}
