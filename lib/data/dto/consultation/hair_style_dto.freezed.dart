// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hair_style_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HairStyleDto _$HairStyleDtoFromJson(Map<String, dynamic> json) {
  return _HairStyleDto.fromJson(json);
}

/// @nodoc
mixin _$HairStyleDto {
  int get hairStyleId => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get styleName => throw _privateConstructorUsedError;
  int get categoryOrder => throw _privateConstructorUsedError;
  int get imageCount => throw _privateConstructorUsedError;
  List<DesignerImageDto> get imageList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HairStyleDtoCopyWith<HairStyleDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HairStyleDtoCopyWith<$Res> {
  factory $HairStyleDtoCopyWith(
          HairStyleDto value, $Res Function(HairStyleDto) then) =
      _$HairStyleDtoCopyWithImpl<$Res, HairStyleDto>;
  @useResult
  $Res call(
      {int hairStyleId,
      String category,
      String styleName,
      int categoryOrder,
      int imageCount,
      List<DesignerImageDto> imageList});
}

/// @nodoc
class _$HairStyleDtoCopyWithImpl<$Res, $Val extends HairStyleDto>
    implements $HairStyleDtoCopyWith<$Res> {
  _$HairStyleDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hairStyleId = null,
    Object? category = null,
    Object? styleName = null,
    Object? categoryOrder = null,
    Object? imageCount = null,
    Object? imageList = null,
  }) {
    return _then(_value.copyWith(
      hairStyleId: null == hairStyleId
          ? _value.hairStyleId
          : hairStyleId // ignore: cast_nullable_to_non_nullable
              as int,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      styleName: null == styleName
          ? _value.styleName
          : styleName // ignore: cast_nullable_to_non_nullable
              as String,
      categoryOrder: null == categoryOrder
          ? _value.categoryOrder
          : categoryOrder // ignore: cast_nullable_to_non_nullable
              as int,
      imageCount: null == imageCount
          ? _value.imageCount
          : imageCount // ignore: cast_nullable_to_non_nullable
              as int,
      imageList: null == imageList
          ? _value.imageList
          : imageList // ignore: cast_nullable_to_non_nullable
              as List<DesignerImageDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HairStyleDtoImplCopyWith<$Res>
    implements $HairStyleDtoCopyWith<$Res> {
  factory _$$HairStyleDtoImplCopyWith(
          _$HairStyleDtoImpl value, $Res Function(_$HairStyleDtoImpl) then) =
      __$$HairStyleDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int hairStyleId,
      String category,
      String styleName,
      int categoryOrder,
      int imageCount,
      List<DesignerImageDto> imageList});
}

/// @nodoc
class __$$HairStyleDtoImplCopyWithImpl<$Res>
    extends _$HairStyleDtoCopyWithImpl<$Res, _$HairStyleDtoImpl>
    implements _$$HairStyleDtoImplCopyWith<$Res> {
  __$$HairStyleDtoImplCopyWithImpl(
      _$HairStyleDtoImpl _value, $Res Function(_$HairStyleDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hairStyleId = null,
    Object? category = null,
    Object? styleName = null,
    Object? categoryOrder = null,
    Object? imageCount = null,
    Object? imageList = null,
  }) {
    return _then(_$HairStyleDtoImpl(
      hairStyleId: null == hairStyleId
          ? _value.hairStyleId
          : hairStyleId // ignore: cast_nullable_to_non_nullable
              as int,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      styleName: null == styleName
          ? _value.styleName
          : styleName // ignore: cast_nullable_to_non_nullable
              as String,
      categoryOrder: null == categoryOrder
          ? _value.categoryOrder
          : categoryOrder // ignore: cast_nullable_to_non_nullable
              as int,
      imageCount: null == imageCount
          ? _value.imageCount
          : imageCount // ignore: cast_nullable_to_non_nullable
              as int,
      imageList: null == imageList
          ? _value._imageList
          : imageList // ignore: cast_nullable_to_non_nullable
              as List<DesignerImageDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HairStyleDtoImpl implements _HairStyleDto {
  _$HairStyleDtoImpl(
      {required this.hairStyleId,
      required this.category,
      required this.styleName,
      required this.categoryOrder,
      required this.imageCount,
      required final List<DesignerImageDto> imageList})
      : _imageList = imageList;

  factory _$HairStyleDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$HairStyleDtoImplFromJson(json);

  @override
  final int hairStyleId;
  @override
  final String category;
  @override
  final String styleName;
  @override
  final int categoryOrder;
  @override
  final int imageCount;
  final List<DesignerImageDto> _imageList;
  @override
  List<DesignerImageDto> get imageList {
    if (_imageList is EqualUnmodifiableListView) return _imageList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_imageList);
  }

  @override
  String toString() {
    return 'HairStyleDto(hairStyleId: $hairStyleId, category: $category, styleName: $styleName, categoryOrder: $categoryOrder, imageCount: $imageCount, imageList: $imageList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HairStyleDtoImpl &&
            (identical(other.hairStyleId, hairStyleId) ||
                other.hairStyleId == hairStyleId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.styleName, styleName) ||
                other.styleName == styleName) &&
            (identical(other.categoryOrder, categoryOrder) ||
                other.categoryOrder == categoryOrder) &&
            (identical(other.imageCount, imageCount) ||
                other.imageCount == imageCount) &&
            const DeepCollectionEquality()
                .equals(other._imageList, _imageList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      hairStyleId,
      category,
      styleName,
      categoryOrder,
      imageCount,
      const DeepCollectionEquality().hash(_imageList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HairStyleDtoImplCopyWith<_$HairStyleDtoImpl> get copyWith =>
      __$$HairStyleDtoImplCopyWithImpl<_$HairStyleDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HairStyleDtoImplToJson(
      this,
    );
  }
}

abstract class _HairStyleDto implements HairStyleDto {
  factory _HairStyleDto(
      {required final int hairStyleId,
      required final String category,
      required final String styleName,
      required final int categoryOrder,
      required final int imageCount,
      required final List<DesignerImageDto> imageList}) = _$HairStyleDtoImpl;

  factory _HairStyleDto.fromJson(Map<String, dynamic> json) =
      _$HairStyleDtoImpl.fromJson;

  @override
  int get hairStyleId;
  @override
  String get category;
  @override
  String get styleName;
  @override
  int get categoryOrder;
  @override
  int get imageCount;
  @override
  List<DesignerImageDto> get imageList;
  @override
  @JsonKey(ignore: true)
  _$$HairStyleDtoImplCopyWith<_$HairStyleDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
