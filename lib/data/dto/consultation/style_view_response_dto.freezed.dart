// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'style_view_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StyleViewResponseDto _$StyleViewResponseDtoFromJson(Map<String, dynamic> json) {
  return _StyleViewResponseDto.fromJson(json);
}

/// @nodoc
mixin _$StyleViewResponseDto {
  StyleDefaultImagesDto get defaultImages => throw _privateConstructorUsedError;
  List<ImageUrlDto> get customerImages => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StyleViewResponseDtoCopyWith<StyleViewResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StyleViewResponseDtoCopyWith<$Res> {
  factory $StyleViewResponseDtoCopyWith(StyleViewResponseDto value,
          $Res Function(StyleViewResponseDto) then) =
      _$StyleViewResponseDtoCopyWithImpl<$Res, StyleViewResponseDto>;
  @useResult
  $Res call(
      {StyleDefaultImagesDto defaultImages, List<ImageUrlDto> customerImages});

  $StyleDefaultImagesDtoCopyWith<$Res> get defaultImages;
}

/// @nodoc
class _$StyleViewResponseDtoCopyWithImpl<$Res,
        $Val extends StyleViewResponseDto>
    implements $StyleViewResponseDtoCopyWith<$Res> {
  _$StyleViewResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? defaultImages = null,
    Object? customerImages = null,
  }) {
    return _then(_value.copyWith(
      defaultImages: null == defaultImages
          ? _value.defaultImages
          : defaultImages // ignore: cast_nullable_to_non_nullable
              as StyleDefaultImagesDto,
      customerImages: null == customerImages
          ? _value.customerImages
          : customerImages // ignore: cast_nullable_to_non_nullable
              as List<ImageUrlDto>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $StyleDefaultImagesDtoCopyWith<$Res> get defaultImages {
    return $StyleDefaultImagesDtoCopyWith<$Res>(_value.defaultImages, (value) {
      return _then(_value.copyWith(defaultImages: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StyleViewResponseDtoImplCopyWith<$Res>
    implements $StyleViewResponseDtoCopyWith<$Res> {
  factory _$$StyleViewResponseDtoImplCopyWith(_$StyleViewResponseDtoImpl value,
          $Res Function(_$StyleViewResponseDtoImpl) then) =
      __$$StyleViewResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {StyleDefaultImagesDto defaultImages, List<ImageUrlDto> customerImages});

  @override
  $StyleDefaultImagesDtoCopyWith<$Res> get defaultImages;
}

/// @nodoc
class __$$StyleViewResponseDtoImplCopyWithImpl<$Res>
    extends _$StyleViewResponseDtoCopyWithImpl<$Res, _$StyleViewResponseDtoImpl>
    implements _$$StyleViewResponseDtoImplCopyWith<$Res> {
  __$$StyleViewResponseDtoImplCopyWithImpl(_$StyleViewResponseDtoImpl _value,
      $Res Function(_$StyleViewResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? defaultImages = null,
    Object? customerImages = null,
  }) {
    return _then(_$StyleViewResponseDtoImpl(
      defaultImages: null == defaultImages
          ? _value.defaultImages
          : defaultImages // ignore: cast_nullable_to_non_nullable
              as StyleDefaultImagesDto,
      customerImages: null == customerImages
          ? _value._customerImages
          : customerImages // ignore: cast_nullable_to_non_nullable
              as List<ImageUrlDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StyleViewResponseDtoImpl implements _StyleViewResponseDto {
  _$StyleViewResponseDtoImpl(
      {required this.defaultImages,
      required final List<ImageUrlDto> customerImages})
      : _customerImages = customerImages;

  factory _$StyleViewResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StyleViewResponseDtoImplFromJson(json);

  @override
  final StyleDefaultImagesDto defaultImages;
  final List<ImageUrlDto> _customerImages;
  @override
  List<ImageUrlDto> get customerImages {
    if (_customerImages is EqualUnmodifiableListView) return _customerImages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_customerImages);
  }

  @override
  String toString() {
    return 'StyleViewResponseDto(defaultImages: $defaultImages, customerImages: $customerImages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StyleViewResponseDtoImpl &&
            (identical(other.defaultImages, defaultImages) ||
                other.defaultImages == defaultImages) &&
            const DeepCollectionEquality()
                .equals(other._customerImages, _customerImages));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, defaultImages,
      const DeepCollectionEquality().hash(_customerImages));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StyleViewResponseDtoImplCopyWith<_$StyleViewResponseDtoImpl>
      get copyWith =>
          __$$StyleViewResponseDtoImplCopyWithImpl<_$StyleViewResponseDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StyleViewResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _StyleViewResponseDto implements StyleViewResponseDto {
  factory _StyleViewResponseDto(
          {required final StyleDefaultImagesDto defaultImages,
          required final List<ImageUrlDto> customerImages}) =
      _$StyleViewResponseDtoImpl;

  factory _StyleViewResponseDto.fromJson(Map<String, dynamic> json) =
      _$StyleViewResponseDtoImpl.fromJson;

  @override
  StyleDefaultImagesDto get defaultImages;
  @override
  List<ImageUrlDto> get customerImages;
  @override
  @JsonKey(ignore: true)
  _$$StyleViewResponseDtoImplCopyWith<_$StyleViewResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
