// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'select_style_image.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SelectStyleImage {
  String get styleName => throw _privateConstructorUsedError;
  String get styleInfo => throw _privateConstructorUsedError;
  String get styleImageUrl => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $SelectStyleImageCopyWith<SelectStyleImage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SelectStyleImageCopyWith<$Res> {
  factory $SelectStyleImageCopyWith(
          SelectStyleImage value, $Res Function(SelectStyleImage) then) =
      _$SelectStyleImageCopyWithImpl<$Res, SelectStyleImage>;
  @useResult
  $Res call({String styleName, String styleInfo, String styleImageUrl});
}

/// @nodoc
class _$SelectStyleImageCopyWithImpl<$Res, $Val extends SelectStyleImage>
    implements $SelectStyleImageCopyWith<$Res> {
  _$SelectStyleImageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleName = null,
    Object? styleInfo = null,
    Object? styleImageUrl = null,
  }) {
    return _then(_value.copyWith(
      styleName: null == styleName
          ? _value.styleName
          : styleName // ignore: cast_nullable_to_non_nullable
              as String,
      styleInfo: null == styleInfo
          ? _value.styleInfo
          : styleInfo // ignore: cast_nullable_to_non_nullable
              as String,
      styleImageUrl: null == styleImageUrl
          ? _value.styleImageUrl
          : styleImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SelectStyleImageImplCopyWith<$Res>
    implements $SelectStyleImageCopyWith<$Res> {
  factory _$$SelectStyleImageImplCopyWith(_$SelectStyleImageImpl value,
          $Res Function(_$SelectStyleImageImpl) then) =
      __$$SelectStyleImageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String styleName, String styleInfo, String styleImageUrl});
}

/// @nodoc
class __$$SelectStyleImageImplCopyWithImpl<$Res>
    extends _$SelectStyleImageCopyWithImpl<$Res, _$SelectStyleImageImpl>
    implements _$$SelectStyleImageImplCopyWith<$Res> {
  __$$SelectStyleImageImplCopyWithImpl(_$SelectStyleImageImpl _value,
      $Res Function(_$SelectStyleImageImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleName = null,
    Object? styleInfo = null,
    Object? styleImageUrl = null,
  }) {
    return _then(_$SelectStyleImageImpl(
      styleName: null == styleName
          ? _value.styleName
          : styleName // ignore: cast_nullable_to_non_nullable
              as String,
      styleInfo: null == styleInfo
          ? _value.styleInfo
          : styleInfo // ignore: cast_nullable_to_non_nullable
              as String,
      styleImageUrl: null == styleImageUrl
          ? _value.styleImageUrl
          : styleImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SelectStyleImageImpl implements _SelectStyleImage {
  _$SelectStyleImageImpl(
      {required this.styleName,
      required this.styleInfo,
      required this.styleImageUrl});

  @override
  final String styleName;
  @override
  final String styleInfo;
  @override
  final String styleImageUrl;

  @override
  String toString() {
    return 'SelectStyleImage(styleName: $styleName, styleInfo: $styleInfo, styleImageUrl: $styleImageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectStyleImageImpl &&
            (identical(other.styleName, styleName) ||
                other.styleName == styleName) &&
            (identical(other.styleInfo, styleInfo) ||
                other.styleInfo == styleInfo) &&
            (identical(other.styleImageUrl, styleImageUrl) ||
                other.styleImageUrl == styleImageUrl));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, styleName, styleInfo, styleImageUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectStyleImageImplCopyWith<_$SelectStyleImageImpl> get copyWith =>
      __$$SelectStyleImageImplCopyWithImpl<_$SelectStyleImageImpl>(
          this, _$identity);
}

abstract class _SelectStyleImage implements SelectStyleImage {
  factory _SelectStyleImage(
      {required final String styleName,
      required final String styleInfo,
      required final String styleImageUrl}) = _$SelectStyleImageImpl;

  @override
  String get styleName;
  @override
  String get styleInfo;
  @override
  String get styleImageUrl;
  @override
  @JsonKey(ignore: true)
  _$$SelectStyleImageImplCopyWith<_$SelectStyleImageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
