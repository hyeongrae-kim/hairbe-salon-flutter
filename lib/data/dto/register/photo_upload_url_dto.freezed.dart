// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photo_upload_url_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PhotoUploadUrlDto _$PhotoUploadUrlDtoFromJson(Map<String, dynamic> json) {
  return _PhotoUploadUrlDto.fromJson(json);
}

/// @nodoc
mixin _$PhotoUploadUrlDto {
  String get presignedUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PhotoUploadUrlDtoCopyWith<PhotoUploadUrlDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PhotoUploadUrlDtoCopyWith<$Res> {
  factory $PhotoUploadUrlDtoCopyWith(
          PhotoUploadUrlDto value, $Res Function(PhotoUploadUrlDto) then) =
      _$PhotoUploadUrlDtoCopyWithImpl<$Res, PhotoUploadUrlDto>;
  @useResult
  $Res call({String presignedUrl});
}

/// @nodoc
class _$PhotoUploadUrlDtoCopyWithImpl<$Res, $Val extends PhotoUploadUrlDto>
    implements $PhotoUploadUrlDtoCopyWith<$Res> {
  _$PhotoUploadUrlDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? presignedUrl = null,
  }) {
    return _then(_value.copyWith(
      presignedUrl: null == presignedUrl
          ? _value.presignedUrl
          : presignedUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PhotoUploadUrlDtoImplCopyWith<$Res>
    implements $PhotoUploadUrlDtoCopyWith<$Res> {
  factory _$$PhotoUploadUrlDtoImplCopyWith(_$PhotoUploadUrlDtoImpl value,
          $Res Function(_$PhotoUploadUrlDtoImpl) then) =
      __$$PhotoUploadUrlDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String presignedUrl});
}

/// @nodoc
class __$$PhotoUploadUrlDtoImplCopyWithImpl<$Res>
    extends _$PhotoUploadUrlDtoCopyWithImpl<$Res, _$PhotoUploadUrlDtoImpl>
    implements _$$PhotoUploadUrlDtoImplCopyWith<$Res> {
  __$$PhotoUploadUrlDtoImplCopyWithImpl(_$PhotoUploadUrlDtoImpl _value,
      $Res Function(_$PhotoUploadUrlDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? presignedUrl = null,
  }) {
    return _then(_$PhotoUploadUrlDtoImpl(
      presignedUrl: null == presignedUrl
          ? _value.presignedUrl
          : presignedUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PhotoUploadUrlDtoImpl implements _PhotoUploadUrlDto {
  _$PhotoUploadUrlDtoImpl({required this.presignedUrl});

  factory _$PhotoUploadUrlDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PhotoUploadUrlDtoImplFromJson(json);

  @override
  final String presignedUrl;

  @override
  String toString() {
    return 'PhotoUploadUrlDto(presignedUrl: $presignedUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhotoUploadUrlDtoImpl &&
            (identical(other.presignedUrl, presignedUrl) ||
                other.presignedUrl == presignedUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, presignedUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PhotoUploadUrlDtoImplCopyWith<_$PhotoUploadUrlDtoImpl> get copyWith =>
      __$$PhotoUploadUrlDtoImplCopyWithImpl<_$PhotoUploadUrlDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PhotoUploadUrlDtoImplToJson(
      this,
    );
  }
}

abstract class _PhotoUploadUrlDto implements PhotoUploadUrlDto {
  factory _PhotoUploadUrlDto({required final String presignedUrl}) =
      _$PhotoUploadUrlDtoImpl;

  factory _PhotoUploadUrlDto.fromJson(Map<String, dynamic> json) =
      _$PhotoUploadUrlDtoImpl.fromJson;

  @override
  String get presignedUrl;
  @override
  @JsonKey(ignore: true)
  _$$PhotoUploadUrlDtoImplCopyWith<_$PhotoUploadUrlDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
