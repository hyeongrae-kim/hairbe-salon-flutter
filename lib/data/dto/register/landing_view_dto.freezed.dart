// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'landing_view_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LandingViewDto _$LandingViewDtoFromJson(Map<String, dynamic> json) {
  return _LandingViewDto.fromJson(json);
}

/// @nodoc
mixin _$LandingViewDto {
  String get backgroundImageUrl => throw _privateConstructorUsedError;
  String get salonLogoImageUrl => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get salonName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LandingViewDtoCopyWith<LandingViewDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LandingViewDtoCopyWith<$Res> {
  factory $LandingViewDtoCopyWith(
          LandingViewDto value, $Res Function(LandingViewDto) then) =
      _$LandingViewDtoCopyWithImpl<$Res, LandingViewDto>;
  @useResult
  $Res call(
      {String backgroundImageUrl,
      String salonLogoImageUrl,
      String description,
      String salonName});
}

/// @nodoc
class _$LandingViewDtoCopyWithImpl<$Res, $Val extends LandingViewDto>
    implements $LandingViewDtoCopyWith<$Res> {
  _$LandingViewDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? backgroundImageUrl = null,
    Object? salonLogoImageUrl = null,
    Object? description = null,
    Object? salonName = null,
  }) {
    return _then(_value.copyWith(
      backgroundImageUrl: null == backgroundImageUrl
          ? _value.backgroundImageUrl
          : backgroundImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      salonLogoImageUrl: null == salonLogoImageUrl
          ? _value.salonLogoImageUrl
          : salonLogoImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      salonName: null == salonName
          ? _value.salonName
          : salonName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LandingViewDtoImplCopyWith<$Res>
    implements $LandingViewDtoCopyWith<$Res> {
  factory _$$LandingViewDtoImplCopyWith(_$LandingViewDtoImpl value,
          $Res Function(_$LandingViewDtoImpl) then) =
      __$$LandingViewDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String backgroundImageUrl,
      String salonLogoImageUrl,
      String description,
      String salonName});
}

/// @nodoc
class __$$LandingViewDtoImplCopyWithImpl<$Res>
    extends _$LandingViewDtoCopyWithImpl<$Res, _$LandingViewDtoImpl>
    implements _$$LandingViewDtoImplCopyWith<$Res> {
  __$$LandingViewDtoImplCopyWithImpl(
      _$LandingViewDtoImpl _value, $Res Function(_$LandingViewDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? backgroundImageUrl = null,
    Object? salonLogoImageUrl = null,
    Object? description = null,
    Object? salonName = null,
  }) {
    return _then(_$LandingViewDtoImpl(
      backgroundImageUrl: null == backgroundImageUrl
          ? _value.backgroundImageUrl
          : backgroundImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      salonLogoImageUrl: null == salonLogoImageUrl
          ? _value.salonLogoImageUrl
          : salonLogoImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      salonName: null == salonName
          ? _value.salonName
          : salonName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LandingViewDtoImpl implements _LandingViewDto {
  _$LandingViewDtoImpl(
      {required this.backgroundImageUrl,
      required this.salonLogoImageUrl,
      required this.description,
      required this.salonName});

  factory _$LandingViewDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$LandingViewDtoImplFromJson(json);

  @override
  final String backgroundImageUrl;
  @override
  final String salonLogoImageUrl;
  @override
  final String description;
  @override
  final String salonName;

  @override
  String toString() {
    return 'LandingViewDto(backgroundImageUrl: $backgroundImageUrl, salonLogoImageUrl: $salonLogoImageUrl, description: $description, salonName: $salonName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LandingViewDtoImpl &&
            (identical(other.backgroundImageUrl, backgroundImageUrl) ||
                other.backgroundImageUrl == backgroundImageUrl) &&
            (identical(other.salonLogoImageUrl, salonLogoImageUrl) ||
                other.salonLogoImageUrl == salonLogoImageUrl) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.salonName, salonName) ||
                other.salonName == salonName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, backgroundImageUrl,
      salonLogoImageUrl, description, salonName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LandingViewDtoImplCopyWith<_$LandingViewDtoImpl> get copyWith =>
      __$$LandingViewDtoImplCopyWithImpl<_$LandingViewDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LandingViewDtoImplToJson(
      this,
    );
  }
}

abstract class _LandingViewDto implements LandingViewDto {
  factory _LandingViewDto(
      {required final String backgroundImageUrl,
      required final String salonLogoImageUrl,
      required final String description,
      required final String salonName}) = _$LandingViewDtoImpl;

  factory _LandingViewDto.fromJson(Map<String, dynamic> json) =
      _$LandingViewDtoImpl.fromJson;

  @override
  String get backgroundImageUrl;
  @override
  String get salonLogoImageUrl;
  @override
  String get description;
  @override
  String get salonName;
  @override
  @JsonKey(ignore: true)
  _$$LandingViewDtoImplCopyWith<_$LandingViewDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
