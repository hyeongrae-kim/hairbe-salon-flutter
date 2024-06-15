// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hair_style_image_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HairStyleImageDto _$HairStyleImageDtoFromJson(Map<String, dynamic> json) {
  return _HairStyleImageDto.fromJson(json);
}

/// @nodoc
mixin _$HairStyleImageDto {
  int get id => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HairStyleImageDtoCopyWith<HairStyleImageDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HairStyleImageDtoCopyWith<$Res> {
  factory $HairStyleImageDtoCopyWith(
          HairStyleImageDto value, $Res Function(HairStyleImageDto) then) =
      _$HairStyleImageDtoCopyWithImpl<$Res, HairStyleImageDto>;
  @useResult
  $Res call({int id, String url});
}

/// @nodoc
class _$HairStyleImageDtoCopyWithImpl<$Res, $Val extends HairStyleImageDto>
    implements $HairStyleImageDtoCopyWith<$Res> {
  _$HairStyleImageDtoCopyWithImpl(this._value, this._then);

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
abstract class _$$HairStyleImageDtoImplCopyWith<$Res>
    implements $HairStyleImageDtoCopyWith<$Res> {
  factory _$$HairStyleImageDtoImplCopyWith(_$HairStyleImageDtoImpl value,
          $Res Function(_$HairStyleImageDtoImpl) then) =
      __$$HairStyleImageDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String url});
}

/// @nodoc
class __$$HairStyleImageDtoImplCopyWithImpl<$Res>
    extends _$HairStyleImageDtoCopyWithImpl<$Res, _$HairStyleImageDtoImpl>
    implements _$$HairStyleImageDtoImplCopyWith<$Res> {
  __$$HairStyleImageDtoImplCopyWithImpl(_$HairStyleImageDtoImpl _value,
      $Res Function(_$HairStyleImageDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? url = null,
  }) {
    return _then(_$HairStyleImageDtoImpl(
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
class _$HairStyleImageDtoImpl implements _HairStyleImageDto {
  _$HairStyleImageDtoImpl({required this.id, required this.url});

  factory _$HairStyleImageDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$HairStyleImageDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String url;

  @override
  String toString() {
    return 'HairStyleImageDto(id: $id, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HairStyleImageDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HairStyleImageDtoImplCopyWith<_$HairStyleImageDtoImpl> get copyWith =>
      __$$HairStyleImageDtoImplCopyWithImpl<_$HairStyleImageDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HairStyleImageDtoImplToJson(
      this,
    );
  }
}

abstract class _HairStyleImageDto implements HairStyleImageDto {
  factory _HairStyleImageDto(
      {required final int id,
      required final String url}) = _$HairStyleImageDtoImpl;

  factory _HairStyleImageDto.fromJson(Map<String, dynamic> json) =
      _$HairStyleImageDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get url;
  @override
  @JsonKey(ignore: true)
  _$$HairStyleImageDtoImplCopyWith<_$HairStyleImageDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
