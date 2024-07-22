// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'salon_info_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SalonInfoDto _$SalonInfoDtoFromJson(Map<String, dynamic> json) {
  return _SalonInfoDto.fromJson(json);
}

/// @nodoc
mixin _$SalonInfoDto {
  String get description => throw _privateConstructorUsedError;
  String get salonName => throw _privateConstructorUsedError;
  String get designerName => throw _privateConstructorUsedError;
  String get backgroundImageUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SalonInfoDtoCopyWith<SalonInfoDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SalonInfoDtoCopyWith<$Res> {
  factory $SalonInfoDtoCopyWith(
          SalonInfoDto value, $Res Function(SalonInfoDto) then) =
      _$SalonInfoDtoCopyWithImpl<$Res, SalonInfoDto>;
  @useResult
  $Res call(
      {String description,
      String salonName,
      String designerName,
      String backgroundImageUrl});
}

/// @nodoc
class _$SalonInfoDtoCopyWithImpl<$Res, $Val extends SalonInfoDto>
    implements $SalonInfoDtoCopyWith<$Res> {
  _$SalonInfoDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? salonName = null,
    Object? designerName = null,
    Object? backgroundImageUrl = null,
  }) {
    return _then(_value.copyWith(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      salonName: null == salonName
          ? _value.salonName
          : salonName // ignore: cast_nullable_to_non_nullable
              as String,
      designerName: null == designerName
          ? _value.designerName
          : designerName // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundImageUrl: null == backgroundImageUrl
          ? _value.backgroundImageUrl
          : backgroundImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SalonInfoDtoImplCopyWith<$Res>
    implements $SalonInfoDtoCopyWith<$Res> {
  factory _$$SalonInfoDtoImplCopyWith(
          _$SalonInfoDtoImpl value, $Res Function(_$SalonInfoDtoImpl) then) =
      __$$SalonInfoDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String description,
      String salonName,
      String designerName,
      String backgroundImageUrl});
}

/// @nodoc
class __$$SalonInfoDtoImplCopyWithImpl<$Res>
    extends _$SalonInfoDtoCopyWithImpl<$Res, _$SalonInfoDtoImpl>
    implements _$$SalonInfoDtoImplCopyWith<$Res> {
  __$$SalonInfoDtoImplCopyWithImpl(
      _$SalonInfoDtoImpl _value, $Res Function(_$SalonInfoDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? salonName = null,
    Object? designerName = null,
    Object? backgroundImageUrl = null,
  }) {
    return _then(_$SalonInfoDtoImpl(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      salonName: null == salonName
          ? _value.salonName
          : salonName // ignore: cast_nullable_to_non_nullable
              as String,
      designerName: null == designerName
          ? _value.designerName
          : designerName // ignore: cast_nullable_to_non_nullable
              as String,
      backgroundImageUrl: null == backgroundImageUrl
          ? _value.backgroundImageUrl
          : backgroundImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SalonInfoDtoImpl implements _SalonInfoDto {
  _$SalonInfoDtoImpl(
      {required this.description,
      required this.salonName,
      required this.designerName,
      required this.backgroundImageUrl});

  factory _$SalonInfoDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SalonInfoDtoImplFromJson(json);

  @override
  final String description;
  @override
  final String salonName;
  @override
  final String designerName;
  @override
  final String backgroundImageUrl;

  @override
  String toString() {
    return 'SalonInfoDto(description: $description, salonName: $salonName, designerName: $designerName, backgroundImageUrl: $backgroundImageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SalonInfoDtoImpl &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.salonName, salonName) ||
                other.salonName == salonName) &&
            (identical(other.designerName, designerName) ||
                other.designerName == designerName) &&
            (identical(other.backgroundImageUrl, backgroundImageUrl) ||
                other.backgroundImageUrl == backgroundImageUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, description, salonName, designerName, backgroundImageUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SalonInfoDtoImplCopyWith<_$SalonInfoDtoImpl> get copyWith =>
      __$$SalonInfoDtoImplCopyWithImpl<_$SalonInfoDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SalonInfoDtoImplToJson(
      this,
    );
  }
}

abstract class _SalonInfoDto implements SalonInfoDto {
  factory _SalonInfoDto(
      {required final String description,
      required final String salonName,
      required final String designerName,
      required final String backgroundImageUrl}) = _$SalonInfoDtoImpl;

  factory _SalonInfoDto.fromJson(Map<String, dynamic> json) =
      _$SalonInfoDtoImpl.fromJson;

  @override
  String get description;
  @override
  String get salonName;
  @override
  String get designerName;
  @override
  String get backgroundImageUrl;
  @override
  @JsonKey(ignore: true)
  _$$SalonInfoDtoImplCopyWith<_$SalonInfoDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
