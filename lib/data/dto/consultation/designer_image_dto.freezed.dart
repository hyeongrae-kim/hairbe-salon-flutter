// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'designer_image_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DesignerImageDto _$DesignerImageDtoFromJson(Map<String, dynamic> json) {
  return _DesignerImageDto.fromJson(json);
}

/// @nodoc
mixin _$DesignerImageDto {
  String get imageUrl => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DesignerImageDtoCopyWith<DesignerImageDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DesignerImageDtoCopyWith<$Res> {
  factory $DesignerImageDtoCopyWith(
          DesignerImageDto value, $Res Function(DesignerImageDto) then) =
      _$DesignerImageDtoCopyWithImpl<$Res, DesignerImageDto>;
  @useResult
  $Res call({String imageUrl, String description});
}

/// @nodoc
class _$DesignerImageDtoCopyWithImpl<$Res, $Val extends DesignerImageDto>
    implements $DesignerImageDtoCopyWith<$Res> {
  _$DesignerImageDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imageUrl = null,
    Object? description = null,
  }) {
    return _then(_value.copyWith(
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DesignerImageDtoImplCopyWith<$Res>
    implements $DesignerImageDtoCopyWith<$Res> {
  factory _$$DesignerImageDtoImplCopyWith(_$DesignerImageDtoImpl value,
          $Res Function(_$DesignerImageDtoImpl) then) =
      __$$DesignerImageDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String imageUrl, String description});
}

/// @nodoc
class __$$DesignerImageDtoImplCopyWithImpl<$Res>
    extends _$DesignerImageDtoCopyWithImpl<$Res, _$DesignerImageDtoImpl>
    implements _$$DesignerImageDtoImplCopyWith<$Res> {
  __$$DesignerImageDtoImplCopyWithImpl(_$DesignerImageDtoImpl _value,
      $Res Function(_$DesignerImageDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imageUrl = null,
    Object? description = null,
  }) {
    return _then(_$DesignerImageDtoImpl(
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DesignerImageDtoImpl implements _DesignerImageDto {
  _$DesignerImageDtoImpl({required this.imageUrl, required this.description});

  factory _$DesignerImageDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DesignerImageDtoImplFromJson(json);

  @override
  final String imageUrl;
  @override
  final String description;

  @override
  String toString() {
    return 'DesignerImageDto(imageUrl: $imageUrl, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DesignerImageDtoImpl &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, imageUrl, description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DesignerImageDtoImplCopyWith<_$DesignerImageDtoImpl> get copyWith =>
      __$$DesignerImageDtoImplCopyWithImpl<_$DesignerImageDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DesignerImageDtoImplToJson(
      this,
    );
  }
}

abstract class _DesignerImageDto implements DesignerImageDto {
  factory _DesignerImageDto(
      {required final String imageUrl,
      required final String description}) = _$DesignerImageDtoImpl;

  factory _DesignerImageDto.fromJson(Map<String, dynamic> json) =
      _$DesignerImageDtoImpl.fromJson;

  @override
  String get imageUrl;
  @override
  String get description;
  @override
  @JsonKey(ignore: true)
  _$$DesignerImageDtoImplCopyWith<_$DesignerImageDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
