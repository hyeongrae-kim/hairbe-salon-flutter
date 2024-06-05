// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'editor_single_image_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EditorSingleImageRequestDto _$EditorSingleImageRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _EditorSingleImageRequestDto.fromJson(json);
}

/// @nodoc
mixin _$EditorSingleImageRequestDto {
  String get imgName => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;
  String get thumbnailName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EditorSingleImageRequestDtoCopyWith<EditorSingleImageRequestDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditorSingleImageRequestDtoCopyWith<$Res> {
  factory $EditorSingleImageRequestDtoCopyWith(
          EditorSingleImageRequestDto value,
          $Res Function(EditorSingleImageRequestDto) then) =
      _$EditorSingleImageRequestDtoCopyWithImpl<$Res,
          EditorSingleImageRequestDto>;
  @useResult
  $Res call(
      {String imgName, String userName, String token, String thumbnailName});
}

/// @nodoc
class _$EditorSingleImageRequestDtoCopyWithImpl<$Res,
        $Val extends EditorSingleImageRequestDto>
    implements $EditorSingleImageRequestDtoCopyWith<$Res> {
  _$EditorSingleImageRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imgName = null,
    Object? userName = null,
    Object? token = null,
    Object? thumbnailName = null,
  }) {
    return _then(_value.copyWith(
      imgName: null == imgName
          ? _value.imgName
          : imgName // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailName: null == thumbnailName
          ? _value.thumbnailName
          : thumbnailName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EditorSingleImageRequestDtoImplCopyWith<$Res>
    implements $EditorSingleImageRequestDtoCopyWith<$Res> {
  factory _$$EditorSingleImageRequestDtoImplCopyWith(
          _$EditorSingleImageRequestDtoImpl value,
          $Res Function(_$EditorSingleImageRequestDtoImpl) then) =
      __$$EditorSingleImageRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String imgName, String userName, String token, String thumbnailName});
}

/// @nodoc
class __$$EditorSingleImageRequestDtoImplCopyWithImpl<$Res>
    extends _$EditorSingleImageRequestDtoCopyWithImpl<$Res,
        _$EditorSingleImageRequestDtoImpl>
    implements _$$EditorSingleImageRequestDtoImplCopyWith<$Res> {
  __$$EditorSingleImageRequestDtoImplCopyWithImpl(
      _$EditorSingleImageRequestDtoImpl _value,
      $Res Function(_$EditorSingleImageRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imgName = null,
    Object? userName = null,
    Object? token = null,
    Object? thumbnailName = null,
  }) {
    return _then(_$EditorSingleImageRequestDtoImpl(
      imgName: null == imgName
          ? _value.imgName
          : imgName // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      thumbnailName: null == thumbnailName
          ? _value.thumbnailName
          : thumbnailName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EditorSingleImageRequestDtoImpl
    implements _EditorSingleImageRequestDto {
  _$EditorSingleImageRequestDtoImpl(
      {required this.imgName,
      required this.userName,
      required this.token,
      required this.thumbnailName});

  factory _$EditorSingleImageRequestDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$EditorSingleImageRequestDtoImplFromJson(json);

  @override
  final String imgName;
  @override
  final String userName;
  @override
  final String token;
  @override
  final String thumbnailName;

  @override
  String toString() {
    return 'EditorSingleImageRequestDto(imgName: $imgName, userName: $userName, token: $token, thumbnailName: $thumbnailName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditorSingleImageRequestDtoImpl &&
            (identical(other.imgName, imgName) || other.imgName == imgName) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.thumbnailName, thumbnailName) ||
                other.thumbnailName == thumbnailName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, imgName, userName, token, thumbnailName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EditorSingleImageRequestDtoImplCopyWith<_$EditorSingleImageRequestDtoImpl>
      get copyWith => __$$EditorSingleImageRequestDtoImplCopyWithImpl<
          _$EditorSingleImageRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EditorSingleImageRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _EditorSingleImageRequestDto
    implements EditorSingleImageRequestDto {
  factory _EditorSingleImageRequestDto(
      {required final String imgName,
      required final String userName,
      required final String token,
      required final String thumbnailName}) = _$EditorSingleImageRequestDtoImpl;

  factory _EditorSingleImageRequestDto.fromJson(Map<String, dynamic> json) =
      _$EditorSingleImageRequestDtoImpl.fromJson;

  @override
  String get imgName;
  @override
  String get userName;
  @override
  String get token;
  @override
  String get thumbnailName;
  @override
  @JsonKey(ignore: true)
  _$$EditorSingleImageRequestDtoImplCopyWith<_$EditorSingleImageRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
