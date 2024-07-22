// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_image_url_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AiImageUrlDto _$AiImageUrlDtoFromJson(Map<String, dynamic> json) {
  return _AiImageUrlDto.fromJson(json);
}

/// @nodoc
mixin _$AiImageUrlDto {
  String get imageUrl => throw _privateConstructorUsedError;
  bool? get isFaceSwap => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AiImageUrlDtoCopyWith<AiImageUrlDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AiImageUrlDtoCopyWith<$Res> {
  factory $AiImageUrlDtoCopyWith(
          AiImageUrlDto value, $Res Function(AiImageUrlDto) then) =
      _$AiImageUrlDtoCopyWithImpl<$Res, AiImageUrlDto>;
  @useResult
  $Res call({String imageUrl, bool? isFaceSwap});
}

/// @nodoc
class _$AiImageUrlDtoCopyWithImpl<$Res, $Val extends AiImageUrlDto>
    implements $AiImageUrlDtoCopyWith<$Res> {
  _$AiImageUrlDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imageUrl = null,
    Object? isFaceSwap = freezed,
  }) {
    return _then(_value.copyWith(
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      isFaceSwap: freezed == isFaceSwap
          ? _value.isFaceSwap
          : isFaceSwap // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AiImageUrlDtoImplCopyWith<$Res>
    implements $AiImageUrlDtoCopyWith<$Res> {
  factory _$$AiImageUrlDtoImplCopyWith(
          _$AiImageUrlDtoImpl value, $Res Function(_$AiImageUrlDtoImpl) then) =
      __$$AiImageUrlDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String imageUrl, bool? isFaceSwap});
}

/// @nodoc
class __$$AiImageUrlDtoImplCopyWithImpl<$Res>
    extends _$AiImageUrlDtoCopyWithImpl<$Res, _$AiImageUrlDtoImpl>
    implements _$$AiImageUrlDtoImplCopyWith<$Res> {
  __$$AiImageUrlDtoImplCopyWithImpl(
      _$AiImageUrlDtoImpl _value, $Res Function(_$AiImageUrlDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imageUrl = null,
    Object? isFaceSwap = freezed,
  }) {
    return _then(_$AiImageUrlDtoImpl(
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      isFaceSwap: freezed == isFaceSwap
          ? _value.isFaceSwap
          : isFaceSwap // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AiImageUrlDtoImpl implements _AiImageUrlDto {
  _$AiImageUrlDtoImpl({required this.imageUrl, required this.isFaceSwap});

  factory _$AiImageUrlDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$AiImageUrlDtoImplFromJson(json);

  @override
  final String imageUrl;
  @override
  final bool? isFaceSwap;

  @override
  String toString() {
    return 'AiImageUrlDto(imageUrl: $imageUrl, isFaceSwap: $isFaceSwap)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AiImageUrlDtoImpl &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.isFaceSwap, isFaceSwap) ||
                other.isFaceSwap == isFaceSwap));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, imageUrl, isFaceSwap);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AiImageUrlDtoImplCopyWith<_$AiImageUrlDtoImpl> get copyWith =>
      __$$AiImageUrlDtoImplCopyWithImpl<_$AiImageUrlDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AiImageUrlDtoImplToJson(
      this,
    );
  }
}

abstract class _AiImageUrlDto implements AiImageUrlDto {
  factory _AiImageUrlDto(
      {required final String imageUrl,
      required final bool? isFaceSwap}) = _$AiImageUrlDtoImpl;

  factory _AiImageUrlDto.fromJson(Map<String, dynamic> json) =
      _$AiImageUrlDtoImpl.fromJson;

  @override
  String get imageUrl;
  @override
  bool? get isFaceSwap;
  @override
  @JsonKey(ignore: true)
  _$$AiImageUrlDtoImplCopyWith<_$AiImageUrlDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
