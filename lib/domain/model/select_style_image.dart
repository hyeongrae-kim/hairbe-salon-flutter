import 'package:freezed_annotation/freezed_annotation.dart';

part 'select_style_image.freezed.dart';

@freezed
class SelectStyleImage with _$SelectStyleImage {
  factory SelectStyleImage({
    required String styleName,
    required String styleInfo,
    required String styleImageUrl,
  }) = _SelectStyleImage;
}
