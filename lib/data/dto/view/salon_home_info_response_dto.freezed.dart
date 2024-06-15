// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'salon_home_info_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SalonHomeInfoResponseDto _$SalonHomeInfoResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _SalonHomeInfoResponseDto.fromJson(json);
}

/// @nodoc
mixin _$SalonHomeInfoResponseDto {
  String get backgroudImageUrl => throw _privateConstructorUsedError;
  String get designerPageThumbnailUrl => throw _privateConstructorUsedError;
  String? get englishName => throw _privateConstructorUsedError;
  String get koreanName => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get designerDescription => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SalonHomeInfoResponseDtoCopyWith<SalonHomeInfoResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SalonHomeInfoResponseDtoCopyWith<$Res> {
  factory $SalonHomeInfoResponseDtoCopyWith(SalonHomeInfoResponseDto value,
          $Res Function(SalonHomeInfoResponseDto) then) =
      _$SalonHomeInfoResponseDtoCopyWithImpl<$Res, SalonHomeInfoResponseDto>;
  @useResult
  $Res call(
      {String backgroudImageUrl,
      String designerPageThumbnailUrl,
      String? englishName,
      String koreanName,
      String description,
      String designerDescription});
}

/// @nodoc
class _$SalonHomeInfoResponseDtoCopyWithImpl<$Res,
        $Val extends SalonHomeInfoResponseDto>
    implements $SalonHomeInfoResponseDtoCopyWith<$Res> {
  _$SalonHomeInfoResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? backgroudImageUrl = null,
    Object? designerPageThumbnailUrl = null,
    Object? englishName = freezed,
    Object? koreanName = null,
    Object? description = null,
    Object? designerDescription = null,
  }) {
    return _then(_value.copyWith(
      backgroudImageUrl: null == backgroudImageUrl
          ? _value.backgroudImageUrl
          : backgroudImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      designerPageThumbnailUrl: null == designerPageThumbnailUrl
          ? _value.designerPageThumbnailUrl
          : designerPageThumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String,
      englishName: freezed == englishName
          ? _value.englishName
          : englishName // ignore: cast_nullable_to_non_nullable
              as String?,
      koreanName: null == koreanName
          ? _value.koreanName
          : koreanName // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      designerDescription: null == designerDescription
          ? _value.designerDescription
          : designerDescription // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SalonHomeInfoResponseDtoImplCopyWith<$Res>
    implements $SalonHomeInfoResponseDtoCopyWith<$Res> {
  factory _$$SalonHomeInfoResponseDtoImplCopyWith(
          _$SalonHomeInfoResponseDtoImpl value,
          $Res Function(_$SalonHomeInfoResponseDtoImpl) then) =
      __$$SalonHomeInfoResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String backgroudImageUrl,
      String designerPageThumbnailUrl,
      String? englishName,
      String koreanName,
      String description,
      String designerDescription});
}

/// @nodoc
class __$$SalonHomeInfoResponseDtoImplCopyWithImpl<$Res>
    extends _$SalonHomeInfoResponseDtoCopyWithImpl<$Res,
        _$SalonHomeInfoResponseDtoImpl>
    implements _$$SalonHomeInfoResponseDtoImplCopyWith<$Res> {
  __$$SalonHomeInfoResponseDtoImplCopyWithImpl(
      _$SalonHomeInfoResponseDtoImpl _value,
      $Res Function(_$SalonHomeInfoResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? backgroudImageUrl = null,
    Object? designerPageThumbnailUrl = null,
    Object? englishName = freezed,
    Object? koreanName = null,
    Object? description = null,
    Object? designerDescription = null,
  }) {
    return _then(_$SalonHomeInfoResponseDtoImpl(
      backgroudImageUrl: null == backgroudImageUrl
          ? _value.backgroudImageUrl
          : backgroudImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      designerPageThumbnailUrl: null == designerPageThumbnailUrl
          ? _value.designerPageThumbnailUrl
          : designerPageThumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String,
      englishName: freezed == englishName
          ? _value.englishName
          : englishName // ignore: cast_nullable_to_non_nullable
              as String?,
      koreanName: null == koreanName
          ? _value.koreanName
          : koreanName // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      designerDescription: null == designerDescription
          ? _value.designerDescription
          : designerDescription // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SalonHomeInfoResponseDtoImpl implements _SalonHomeInfoResponseDto {
  _$SalonHomeInfoResponseDtoImpl(
      {required this.backgroudImageUrl,
      required this.designerPageThumbnailUrl,
      required this.englishName,
      required this.koreanName,
      required this.description,
      required this.designerDescription});

  factory _$SalonHomeInfoResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SalonHomeInfoResponseDtoImplFromJson(json);

  @override
  final String backgroudImageUrl;
  @override
  final String designerPageThumbnailUrl;
  @override
  final String? englishName;
  @override
  final String koreanName;
  @override
  final String description;
  @override
  final String designerDescription;

  @override
  String toString() {
    return 'SalonHomeInfoResponseDto(backgroudImageUrl: $backgroudImageUrl, designerPageThumbnailUrl: $designerPageThumbnailUrl, englishName: $englishName, koreanName: $koreanName, description: $description, designerDescription: $designerDescription)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SalonHomeInfoResponseDtoImpl &&
            (identical(other.backgroudImageUrl, backgroudImageUrl) ||
                other.backgroudImageUrl == backgroudImageUrl) &&
            (identical(
                    other.designerPageThumbnailUrl, designerPageThumbnailUrl) ||
                other.designerPageThumbnailUrl == designerPageThumbnailUrl) &&
            (identical(other.englishName, englishName) ||
                other.englishName == englishName) &&
            (identical(other.koreanName, koreanName) ||
                other.koreanName == koreanName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.designerDescription, designerDescription) ||
                other.designerDescription == designerDescription));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      backgroudImageUrl,
      designerPageThumbnailUrl,
      englishName,
      koreanName,
      description,
      designerDescription);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SalonHomeInfoResponseDtoImplCopyWith<_$SalonHomeInfoResponseDtoImpl>
      get copyWith => __$$SalonHomeInfoResponseDtoImplCopyWithImpl<
          _$SalonHomeInfoResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SalonHomeInfoResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _SalonHomeInfoResponseDto implements SalonHomeInfoResponseDto {
  factory _SalonHomeInfoResponseDto(
          {required final String backgroudImageUrl,
          required final String designerPageThumbnailUrl,
          required final String? englishName,
          required final String koreanName,
          required final String description,
          required final String designerDescription}) =
      _$SalonHomeInfoResponseDtoImpl;

  factory _SalonHomeInfoResponseDto.fromJson(Map<String, dynamic> json) =
      _$SalonHomeInfoResponseDtoImpl.fromJson;

  @override
  String get backgroudImageUrl;
  @override
  String get designerPageThumbnailUrl;
  @override
  String? get englishName;
  @override
  String get koreanName;
  @override
  String get description;
  @override
  String get designerDescription;
  @override
  @JsonKey(ignore: true)
  _$$SalonHomeInfoResponseDtoImplCopyWith<_$SalonHomeInfoResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
