// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_default_data_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HomeDefaultDataDto _$HomeDefaultDataDtoFromJson(Map<String, dynamic> json) {
  return _HomeDefaultDataDto.fromJson(json);
}

/// @nodoc
mixin _$HomeDefaultDataDto {
  SalonInfoDto get salonInfo => throw _privateConstructorUsedError;
  StylesByCategory get stylesByCategory => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HomeDefaultDataDtoCopyWith<HomeDefaultDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeDefaultDataDtoCopyWith<$Res> {
  factory $HomeDefaultDataDtoCopyWith(
          HomeDefaultDataDto value, $Res Function(HomeDefaultDataDto) then) =
      _$HomeDefaultDataDtoCopyWithImpl<$Res, HomeDefaultDataDto>;
  @useResult
  $Res call({SalonInfoDto salonInfo, StylesByCategory stylesByCategory});

  $SalonInfoDtoCopyWith<$Res> get salonInfo;
  $StylesByCategoryCopyWith<$Res> get stylesByCategory;
}

/// @nodoc
class _$HomeDefaultDataDtoCopyWithImpl<$Res, $Val extends HomeDefaultDataDto>
    implements $HomeDefaultDataDtoCopyWith<$Res> {
  _$HomeDefaultDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? salonInfo = null,
    Object? stylesByCategory = null,
  }) {
    return _then(_value.copyWith(
      salonInfo: null == salonInfo
          ? _value.salonInfo
          : salonInfo // ignore: cast_nullable_to_non_nullable
              as SalonInfoDto,
      stylesByCategory: null == stylesByCategory
          ? _value.stylesByCategory
          : stylesByCategory // ignore: cast_nullable_to_non_nullable
              as StylesByCategory,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SalonInfoDtoCopyWith<$Res> get salonInfo {
    return $SalonInfoDtoCopyWith<$Res>(_value.salonInfo, (value) {
      return _then(_value.copyWith(salonInfo: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $StylesByCategoryCopyWith<$Res> get stylesByCategory {
    return $StylesByCategoryCopyWith<$Res>(_value.stylesByCategory, (value) {
      return _then(_value.copyWith(stylesByCategory: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HomeDefaultDataDtoImplCopyWith<$Res>
    implements $HomeDefaultDataDtoCopyWith<$Res> {
  factory _$$HomeDefaultDataDtoImplCopyWith(_$HomeDefaultDataDtoImpl value,
          $Res Function(_$HomeDefaultDataDtoImpl) then) =
      __$$HomeDefaultDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SalonInfoDto salonInfo, StylesByCategory stylesByCategory});

  @override
  $SalonInfoDtoCopyWith<$Res> get salonInfo;
  @override
  $StylesByCategoryCopyWith<$Res> get stylesByCategory;
}

/// @nodoc
class __$$HomeDefaultDataDtoImplCopyWithImpl<$Res>
    extends _$HomeDefaultDataDtoCopyWithImpl<$Res, _$HomeDefaultDataDtoImpl>
    implements _$$HomeDefaultDataDtoImplCopyWith<$Res> {
  __$$HomeDefaultDataDtoImplCopyWithImpl(_$HomeDefaultDataDtoImpl _value,
      $Res Function(_$HomeDefaultDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? salonInfo = null,
    Object? stylesByCategory = null,
  }) {
    return _then(_$HomeDefaultDataDtoImpl(
      salonInfo: null == salonInfo
          ? _value.salonInfo
          : salonInfo // ignore: cast_nullable_to_non_nullable
              as SalonInfoDto,
      stylesByCategory: null == stylesByCategory
          ? _value.stylesByCategory
          : stylesByCategory // ignore: cast_nullable_to_non_nullable
              as StylesByCategory,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HomeDefaultDataDtoImpl implements _HomeDefaultDataDto {
  _$HomeDefaultDataDtoImpl(
      {required this.salonInfo, required this.stylesByCategory});

  factory _$HomeDefaultDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$HomeDefaultDataDtoImplFromJson(json);

  @override
  final SalonInfoDto salonInfo;
  @override
  final StylesByCategory stylesByCategory;

  @override
  String toString() {
    return 'HomeDefaultDataDto(salonInfo: $salonInfo, stylesByCategory: $stylesByCategory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeDefaultDataDtoImpl &&
            (identical(other.salonInfo, salonInfo) ||
                other.salonInfo == salonInfo) &&
            (identical(other.stylesByCategory, stylesByCategory) ||
                other.stylesByCategory == stylesByCategory));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, salonInfo, stylesByCategory);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeDefaultDataDtoImplCopyWith<_$HomeDefaultDataDtoImpl> get copyWith =>
      __$$HomeDefaultDataDtoImplCopyWithImpl<_$HomeDefaultDataDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HomeDefaultDataDtoImplToJson(
      this,
    );
  }
}

abstract class _HomeDefaultDataDto implements HomeDefaultDataDto {
  factory _HomeDefaultDataDto(
          {required final SalonInfoDto salonInfo,
          required final StylesByCategory stylesByCategory}) =
      _$HomeDefaultDataDtoImpl;

  factory _HomeDefaultDataDto.fromJson(Map<String, dynamic> json) =
      _$HomeDefaultDataDtoImpl.fromJson;

  @override
  SalonInfoDto get salonInfo;
  @override
  StylesByCategory get stylesByCategory;
  @override
  @JsonKey(ignore: true)
  _$$HomeDefaultDataDtoImplCopyWith<_$HomeDefaultDataDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
