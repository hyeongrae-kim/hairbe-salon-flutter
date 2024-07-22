import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/presentation/consultation/provider/designer_image.dart';

part 'style_detail_state.freezed.dart';

@freezed
class StyleDetailState with _$StyleDetailState {
  factory StyleDetailState({
    required List<DesignerImage> designerImages,
    required List<String> customerImages,
  }) = _StyleDetailState;
}
