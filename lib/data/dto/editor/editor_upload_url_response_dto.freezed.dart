// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'editor_upload_url_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EditorUploadUrlResponseDto _$EditorUploadUrlResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _EditorUploadUrlResponseDto.fromJson(json);
}

/// @nodoc
mixin _$EditorUploadUrlResponseDto {
  String get objectKey => throw _privateConstructorUsedError;
  String get presignedUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EditorUploadUrlResponseDtoCopyWith<EditorUploadUrlResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditorUploadUrlResponseDtoCopyWith<$Res> {
  factory $EditorUploadUrlResponseDtoCopyWith(EditorUploadUrlResponseDto value,
          $Res Function(EditorUploadUrlResponseDto) then) =
      _$EditorUploadUrlResponseDtoCopyWithImpl<$Res,
          EditorUploadUrlResponseDto>;
  @useResult
  $Res call({String objectKey, String presignedUrl});
}

/// @nodoc
class _$EditorUploadUrlResponseDtoCopyWithImpl<$Res,
        $Val extends EditorUploadUrlResponseDto>
    implements $EditorUploadUrlResponseDtoCopyWith<$Res> {
  _$EditorUploadUrlResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? objectKey = null,
    Object? presignedUrl = null,
  }) {
    return _then(_value.copyWith(
      objectKey: null == objectKey
          ? _value.objectKey
          : objectKey // ignore: cast_nullable_to_non_nullable
              as String,
      presignedUrl: null == presignedUrl
          ? _value.presignedUrl
          : presignedUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EditorUploadUrlResponseDtoImplCopyWith<$Res>
    implements $EditorUploadUrlResponseDtoCopyWith<$Res> {
  factory _$$EditorUploadUrlResponseDtoImplCopyWith(
          _$EditorUploadUrlResponseDtoImpl value,
          $Res Function(_$EditorUploadUrlResponseDtoImpl) then) =
      __$$EditorUploadUrlResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String objectKey, String presignedUrl});
}

/// @nodoc
class __$$EditorUploadUrlResponseDtoImplCopyWithImpl<$Res>
    extends _$EditorUploadUrlResponseDtoCopyWithImpl<$Res,
        _$EditorUploadUrlResponseDtoImpl>
    implements _$$EditorUploadUrlResponseDtoImplCopyWith<$Res> {
  __$$EditorUploadUrlResponseDtoImplCopyWithImpl(
      _$EditorUploadUrlResponseDtoImpl _value,
      $Res Function(_$EditorUploadUrlResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? objectKey = null,
    Object? presignedUrl = null,
  }) {
    return _then(_$EditorUploadUrlResponseDtoImpl(
      objectKey: null == objectKey
          ? _value.objectKey
          : objectKey // ignore: cast_nullable_to_non_nullable
              as String,
      presignedUrl: null == presignedUrl
          ? _value.presignedUrl
          : presignedUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EditorUploadUrlResponseDtoImpl implements _EditorUploadUrlResponseDto {
  _$EditorUploadUrlResponseDtoImpl(
      {required this.objectKey, required this.presignedUrl});

  factory _$EditorUploadUrlResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$EditorUploadUrlResponseDtoImplFromJson(json);

  @override
  final String objectKey;
  @override
  final String presignedUrl;

  @override
  String toString() {
    return 'EditorUploadUrlResponseDto(objectKey: $objectKey, presignedUrl: $presignedUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditorUploadUrlResponseDtoImpl &&
            (identical(other.objectKey, objectKey) ||
                other.objectKey == objectKey) &&
            (identical(other.presignedUrl, presignedUrl) ||
                other.presignedUrl == presignedUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, objectKey, presignedUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EditorUploadUrlResponseDtoImplCopyWith<_$EditorUploadUrlResponseDtoImpl>
      get copyWith => __$$EditorUploadUrlResponseDtoImplCopyWithImpl<
          _$EditorUploadUrlResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EditorUploadUrlResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _EditorUploadUrlResponseDto
    implements EditorUploadUrlResponseDto {
  factory _EditorUploadUrlResponseDto(
      {required final String objectKey,
      required final String presignedUrl}) = _$EditorUploadUrlResponseDtoImpl;

  factory _EditorUploadUrlResponseDto.fromJson(Map<String, dynamic> json) =
      _$EditorUploadUrlResponseDtoImpl.fromJson;

  @override
  String get objectKey;
  @override
  String get presignedUrl;
  @override
  @JsonKey(ignore: true)
  _$$EditorUploadUrlResponseDtoImplCopyWith<_$EditorUploadUrlResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
