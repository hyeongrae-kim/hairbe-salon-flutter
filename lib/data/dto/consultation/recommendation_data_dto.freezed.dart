// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recommendation_data_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecommendationDataDto _$RecommendationDataDtoFromJson(
    Map<String, dynamic> json) {
  return _RecommendationDataDto.fromJson(json);
}

/// @nodoc
mixin _$RecommendationDataDto {
  int get hairStyleId => throw _privateConstructorUsedError;
  String get styleName => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  List<AiImageUrlDto> get imageDataList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RecommendationDataDtoCopyWith<RecommendationDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecommendationDataDtoCopyWith<$Res> {
  factory $RecommendationDataDtoCopyWith(RecommendationDataDto value,
          $Res Function(RecommendationDataDto) then) =
      _$RecommendationDataDtoCopyWithImpl<$Res, RecommendationDataDto>;
  @useResult
  $Res call(
      {int hairStyleId,
      String styleName,
      String category,
      List<AiImageUrlDto> imageDataList});
}

/// @nodoc
class _$RecommendationDataDtoCopyWithImpl<$Res,
        $Val extends RecommendationDataDto>
    implements $RecommendationDataDtoCopyWith<$Res> {
  _$RecommendationDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hairStyleId = null,
    Object? styleName = null,
    Object? category = null,
    Object? imageDataList = null,
  }) {
    return _then(_value.copyWith(
      hairStyleId: null == hairStyleId
          ? _value.hairStyleId
          : hairStyleId // ignore: cast_nullable_to_non_nullable
              as int,
      styleName: null == styleName
          ? _value.styleName
          : styleName // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      imageDataList: null == imageDataList
          ? _value.imageDataList
          : imageDataList // ignore: cast_nullable_to_non_nullable
              as List<AiImageUrlDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecommendationDataDtoImplCopyWith<$Res>
    implements $RecommendationDataDtoCopyWith<$Res> {
  factory _$$RecommendationDataDtoImplCopyWith(
          _$RecommendationDataDtoImpl value,
          $Res Function(_$RecommendationDataDtoImpl) then) =
      __$$RecommendationDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int hairStyleId,
      String styleName,
      String category,
      List<AiImageUrlDto> imageDataList});
}

/// @nodoc
class __$$RecommendationDataDtoImplCopyWithImpl<$Res>
    extends _$RecommendationDataDtoCopyWithImpl<$Res,
        _$RecommendationDataDtoImpl>
    implements _$$RecommendationDataDtoImplCopyWith<$Res> {
  __$$RecommendationDataDtoImplCopyWithImpl(_$RecommendationDataDtoImpl _value,
      $Res Function(_$RecommendationDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hairStyleId = null,
    Object? styleName = null,
    Object? category = null,
    Object? imageDataList = null,
  }) {
    return _then(_$RecommendationDataDtoImpl(
      hairStyleId: null == hairStyleId
          ? _value.hairStyleId
          : hairStyleId // ignore: cast_nullable_to_non_nullable
              as int,
      styleName: null == styleName
          ? _value.styleName
          : styleName // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      imageDataList: null == imageDataList
          ? _value._imageDataList
          : imageDataList // ignore: cast_nullable_to_non_nullable
              as List<AiImageUrlDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecommendationDataDtoImpl implements _RecommendationDataDto {
  _$RecommendationDataDtoImpl(
      {required this.hairStyleId,
      required this.styleName,
      required this.category,
      required final List<AiImageUrlDto> imageDataList})
      : _imageDataList = imageDataList;

  factory _$RecommendationDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecommendationDataDtoImplFromJson(json);

  @override
  final int hairStyleId;
  @override
  final String styleName;
  @override
  final String category;
  final List<AiImageUrlDto> _imageDataList;
  @override
  List<AiImageUrlDto> get imageDataList {
    if (_imageDataList is EqualUnmodifiableListView) return _imageDataList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_imageDataList);
  }

  @override
  String toString() {
    return 'RecommendationDataDto(hairStyleId: $hairStyleId, styleName: $styleName, category: $category, imageDataList: $imageDataList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecommendationDataDtoImpl &&
            (identical(other.hairStyleId, hairStyleId) ||
                other.hairStyleId == hairStyleId) &&
            (identical(other.styleName, styleName) ||
                other.styleName == styleName) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality()
                .equals(other._imageDataList, _imageDataList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, hairStyleId, styleName, category,
      const DeepCollectionEquality().hash(_imageDataList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecommendationDataDtoImplCopyWith<_$RecommendationDataDtoImpl>
      get copyWith => __$$RecommendationDataDtoImplCopyWithImpl<
          _$RecommendationDataDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecommendationDataDtoImplToJson(
      this,
    );
  }
}

abstract class _RecommendationDataDto implements RecommendationDataDto {
  factory _RecommendationDataDto(
          {required final int hairStyleId,
          required final String styleName,
          required final String category,
          required final List<AiImageUrlDto> imageDataList}) =
      _$RecommendationDataDtoImpl;

  factory _RecommendationDataDto.fromJson(Map<String, dynamic> json) =
      _$RecommendationDataDtoImpl.fromJson;

  @override
  int get hairStyleId;
  @override
  String get styleName;
  @override
  String get category;
  @override
  List<AiImageUrlDto> get imageDataList;
  @override
  @JsonKey(ignore: true)
  _$$RecommendationDataDtoImplCopyWith<_$RecommendationDataDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
