// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_view_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HomeViewResponseDto _$HomeViewResponseDtoFromJson(Map<String, dynamic> json) {
  return _HomeViewResponseDto.fromJson(json);
}

/// @nodoc
mixin _$HomeViewResponseDto {
  HomeDefaultDataDto get defaultData => throw _privateConstructorUsedError;
  List<ImageUrlDto> get customerImages => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HomeViewResponseDtoCopyWith<HomeViewResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeViewResponseDtoCopyWith<$Res> {
  factory $HomeViewResponseDtoCopyWith(
          HomeViewResponseDto value, $Res Function(HomeViewResponseDto) then) =
      _$HomeViewResponseDtoCopyWithImpl<$Res, HomeViewResponseDto>;
  @useResult
  $Res call({HomeDefaultDataDto defaultData, List<ImageUrlDto> customerImages});

  $HomeDefaultDataDtoCopyWith<$Res> get defaultData;
}

/// @nodoc
class _$HomeViewResponseDtoCopyWithImpl<$Res, $Val extends HomeViewResponseDto>
    implements $HomeViewResponseDtoCopyWith<$Res> {
  _$HomeViewResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? defaultData = null,
    Object? customerImages = null,
  }) {
    return _then(_value.copyWith(
      defaultData: null == defaultData
          ? _value.defaultData
          : defaultData // ignore: cast_nullable_to_non_nullable
              as HomeDefaultDataDto,
      customerImages: null == customerImages
          ? _value.customerImages
          : customerImages // ignore: cast_nullable_to_non_nullable
              as List<ImageUrlDto>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $HomeDefaultDataDtoCopyWith<$Res> get defaultData {
    return $HomeDefaultDataDtoCopyWith<$Res>(_value.defaultData, (value) {
      return _then(_value.copyWith(defaultData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HomeViewResponseDtoImplCopyWith<$Res>
    implements $HomeViewResponseDtoCopyWith<$Res> {
  factory _$$HomeViewResponseDtoImplCopyWith(_$HomeViewResponseDtoImpl value,
          $Res Function(_$HomeViewResponseDtoImpl) then) =
      __$$HomeViewResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({HomeDefaultDataDto defaultData, List<ImageUrlDto> customerImages});

  @override
  $HomeDefaultDataDtoCopyWith<$Res> get defaultData;
}

/// @nodoc
class __$$HomeViewResponseDtoImplCopyWithImpl<$Res>
    extends _$HomeViewResponseDtoCopyWithImpl<$Res, _$HomeViewResponseDtoImpl>
    implements _$$HomeViewResponseDtoImplCopyWith<$Res> {
  __$$HomeViewResponseDtoImplCopyWithImpl(_$HomeViewResponseDtoImpl _value,
      $Res Function(_$HomeViewResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? defaultData = null,
    Object? customerImages = null,
  }) {
    return _then(_$HomeViewResponseDtoImpl(
      defaultData: null == defaultData
          ? _value.defaultData
          : defaultData // ignore: cast_nullable_to_non_nullable
              as HomeDefaultDataDto,
      customerImages: null == customerImages
          ? _value._customerImages
          : customerImages // ignore: cast_nullable_to_non_nullable
              as List<ImageUrlDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HomeViewResponseDtoImpl implements _HomeViewResponseDto {
  _$HomeViewResponseDtoImpl(
      {required this.defaultData,
      required final List<ImageUrlDto> customerImages})
      : _customerImages = customerImages;

  factory _$HomeViewResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$HomeViewResponseDtoImplFromJson(json);

  @override
  final HomeDefaultDataDto defaultData;
  final List<ImageUrlDto> _customerImages;
  @override
  List<ImageUrlDto> get customerImages {
    if (_customerImages is EqualUnmodifiableListView) return _customerImages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_customerImages);
  }

  @override
  String toString() {
    return 'HomeViewResponseDto(defaultData: $defaultData, customerImages: $customerImages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeViewResponseDtoImpl &&
            (identical(other.defaultData, defaultData) ||
                other.defaultData == defaultData) &&
            const DeepCollectionEquality()
                .equals(other._customerImages, _customerImages));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, defaultData,
      const DeepCollectionEquality().hash(_customerImages));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeViewResponseDtoImplCopyWith<_$HomeViewResponseDtoImpl> get copyWith =>
      __$$HomeViewResponseDtoImplCopyWithImpl<_$HomeViewResponseDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HomeViewResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _HomeViewResponseDto implements HomeViewResponseDto {
  factory _HomeViewResponseDto(
          {required final HomeDefaultDataDto defaultData,
          required final List<ImageUrlDto> customerImages}) =
      _$HomeViewResponseDtoImpl;

  factory _HomeViewResponseDto.fromJson(Map<String, dynamic> json) =
      _$HomeViewResponseDtoImpl.fromJson;

  @override
  HomeDefaultDataDto get defaultData;
  @override
  List<ImageUrlDto> get customerImages;
  @override
  @JsonKey(ignore: true)
  _$$HomeViewResponseDtoImplCopyWith<_$HomeViewResponseDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
