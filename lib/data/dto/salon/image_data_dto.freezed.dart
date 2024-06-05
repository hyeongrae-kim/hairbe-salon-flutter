// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_data_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ImageDataDto _$ImageDataDtoFromJson(Map<String, dynamic> json) {
  return _ImageDataDto.fromJson(json);
}

/// @nodoc
mixin _$ImageDataDto {
  int get id => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ImageDataDtoCopyWith<ImageDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImageDataDtoCopyWith<$Res> {
  factory $ImageDataDtoCopyWith(
          ImageDataDto value, $Res Function(ImageDataDto) then) =
      _$ImageDataDtoCopyWithImpl<$Res, ImageDataDto>;
  @useResult
  $Res call({int id, String url});
}

/// @nodoc
class _$ImageDataDtoCopyWithImpl<$Res, $Val extends ImageDataDto>
    implements $ImageDataDtoCopyWith<$Res> {
  _$ImageDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? url = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ImageDataDtoImplCopyWith<$Res>
    implements $ImageDataDtoCopyWith<$Res> {
  factory _$$ImageDataDtoImplCopyWith(
          _$ImageDataDtoImpl value, $Res Function(_$ImageDataDtoImpl) then) =
      __$$ImageDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String url});
}

/// @nodoc
class __$$ImageDataDtoImplCopyWithImpl<$Res>
    extends _$ImageDataDtoCopyWithImpl<$Res, _$ImageDataDtoImpl>
    implements _$$ImageDataDtoImplCopyWith<$Res> {
  __$$ImageDataDtoImplCopyWithImpl(
      _$ImageDataDtoImpl _value, $Res Function(_$ImageDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? url = null,
  }) {
    return _then(_$ImageDataDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ImageDataDtoImpl implements _ImageDataDto {
  _$ImageDataDtoImpl({required this.id, required this.url});

  factory _$ImageDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImageDataDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String url;

  @override
  String toString() {
    return 'ImageDataDto(id: $id, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImageDataDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ImageDataDtoImplCopyWith<_$ImageDataDtoImpl> get copyWith =>
      __$$ImageDataDtoImplCopyWithImpl<_$ImageDataDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImageDataDtoImplToJson(
      this,
    );
  }
}

abstract class _ImageDataDto implements ImageDataDto {
  factory _ImageDataDto({required final int id, required final String url}) =
      _$ImageDataDtoImpl;

  factory _ImageDataDto.fromJson(Map<String, dynamic> json) =
      _$ImageDataDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get url;
  @override
  @JsonKey(ignore: true)
  _$$ImageDataDtoImplCopyWith<_$ImageDataDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
