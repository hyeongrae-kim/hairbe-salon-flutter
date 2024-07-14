// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'style_default_images_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StyleDefaultImagesDto _$StyleDefaultImagesDtoFromJson(
    Map<String, dynamic> json) {
  return _StyleDefaultImagesDto.fromJson(json);
}

/// @nodoc
mixin _$StyleDefaultImagesDto {
  List<DesignerImageDto> get designerImages =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StyleDefaultImagesDtoCopyWith<StyleDefaultImagesDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StyleDefaultImagesDtoCopyWith<$Res> {
  factory $StyleDefaultImagesDtoCopyWith(StyleDefaultImagesDto value,
          $Res Function(StyleDefaultImagesDto) then) =
      _$StyleDefaultImagesDtoCopyWithImpl<$Res, StyleDefaultImagesDto>;
  @useResult
  $Res call({List<DesignerImageDto> designerImages});
}

/// @nodoc
class _$StyleDefaultImagesDtoCopyWithImpl<$Res,
        $Val extends StyleDefaultImagesDto>
    implements $StyleDefaultImagesDtoCopyWith<$Res> {
  _$StyleDefaultImagesDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? designerImages = null,
  }) {
    return _then(_value.copyWith(
      designerImages: null == designerImages
          ? _value.designerImages
          : designerImages // ignore: cast_nullable_to_non_nullable
              as List<DesignerImageDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StyleDefaultImagesDtoImplCopyWith<$Res>
    implements $StyleDefaultImagesDtoCopyWith<$Res> {
  factory _$$StyleDefaultImagesDtoImplCopyWith(
          _$StyleDefaultImagesDtoImpl value,
          $Res Function(_$StyleDefaultImagesDtoImpl) then) =
      __$$StyleDefaultImagesDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<DesignerImageDto> designerImages});
}

/// @nodoc
class __$$StyleDefaultImagesDtoImplCopyWithImpl<$Res>
    extends _$StyleDefaultImagesDtoCopyWithImpl<$Res,
        _$StyleDefaultImagesDtoImpl>
    implements _$$StyleDefaultImagesDtoImplCopyWith<$Res> {
  __$$StyleDefaultImagesDtoImplCopyWithImpl(_$StyleDefaultImagesDtoImpl _value,
      $Res Function(_$StyleDefaultImagesDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? designerImages = null,
  }) {
    return _then(_$StyleDefaultImagesDtoImpl(
      designerImages: null == designerImages
          ? _value._designerImages
          : designerImages // ignore: cast_nullable_to_non_nullable
              as List<DesignerImageDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StyleDefaultImagesDtoImpl implements _StyleDefaultImagesDto {
  _$StyleDefaultImagesDtoImpl(
      {required final List<DesignerImageDto> designerImages})
      : _designerImages = designerImages;

  factory _$StyleDefaultImagesDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StyleDefaultImagesDtoImplFromJson(json);

  final List<DesignerImageDto> _designerImages;
  @override
  List<DesignerImageDto> get designerImages {
    if (_designerImages is EqualUnmodifiableListView) return _designerImages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_designerImages);
  }

  @override
  String toString() {
    return 'StyleDefaultImagesDto(designerImages: $designerImages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StyleDefaultImagesDtoImpl &&
            const DeepCollectionEquality()
                .equals(other._designerImages, _designerImages));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_designerImages));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StyleDefaultImagesDtoImplCopyWith<_$StyleDefaultImagesDtoImpl>
      get copyWith => __$$StyleDefaultImagesDtoImplCopyWithImpl<
          _$StyleDefaultImagesDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StyleDefaultImagesDtoImplToJson(
      this,
    );
  }
}

abstract class _StyleDefaultImagesDto implements StyleDefaultImagesDto {
  factory _StyleDefaultImagesDto(
          {required final List<DesignerImageDto> designerImages}) =
      _$StyleDefaultImagesDtoImpl;

  factory _StyleDefaultImagesDto.fromJson(Map<String, dynamic> json) =
      _$StyleDefaultImagesDtoImpl.fromJson;

  @override
  List<DesignerImageDto> get designerImages;
  @override
  @JsonKey(ignore: true)
  _$$StyleDefaultImagesDtoImplCopyWith<_$StyleDefaultImagesDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
