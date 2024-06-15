// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'style_image_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StyleImageDto _$StyleImageDtoFromJson(Map<String, dynamic> json) {
  return _StyleImageDto.fromJson(json);
}

/// @nodoc
mixin _$StyleImageDto {
  HairStyleFilterDto get hairStyleFilterDto =>
      throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<HairStyleImageDto> get hairStyleImageDtoList =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StyleImageDtoCopyWith<StyleImageDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StyleImageDtoCopyWith<$Res> {
  factory $StyleImageDtoCopyWith(
          StyleImageDto value, $Res Function(StyleImageDto) then) =
      _$StyleImageDtoCopyWithImpl<$Res, StyleImageDto>;
  @useResult
  $Res call(
      {HairStyleFilterDto hairStyleFilterDto,
      String? description,
      List<HairStyleImageDto> hairStyleImageDtoList});

  $HairStyleFilterDtoCopyWith<$Res> get hairStyleFilterDto;
}

/// @nodoc
class _$StyleImageDtoCopyWithImpl<$Res, $Val extends StyleImageDto>
    implements $StyleImageDtoCopyWith<$Res> {
  _$StyleImageDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hairStyleFilterDto = null,
    Object? description = freezed,
    Object? hairStyleImageDtoList = null,
  }) {
    return _then(_value.copyWith(
      hairStyleFilterDto: null == hairStyleFilterDto
          ? _value.hairStyleFilterDto
          : hairStyleFilterDto // ignore: cast_nullable_to_non_nullable
              as HairStyleFilterDto,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      hairStyleImageDtoList: null == hairStyleImageDtoList
          ? _value.hairStyleImageDtoList
          : hairStyleImageDtoList // ignore: cast_nullable_to_non_nullable
              as List<HairStyleImageDto>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $HairStyleFilterDtoCopyWith<$Res> get hairStyleFilterDto {
    return $HairStyleFilterDtoCopyWith<$Res>(_value.hairStyleFilterDto,
        (value) {
      return _then(_value.copyWith(hairStyleFilterDto: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StyleImageDtoImplCopyWith<$Res>
    implements $StyleImageDtoCopyWith<$Res> {
  factory _$$StyleImageDtoImplCopyWith(
          _$StyleImageDtoImpl value, $Res Function(_$StyleImageDtoImpl) then) =
      __$$StyleImageDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {HairStyleFilterDto hairStyleFilterDto,
      String? description,
      List<HairStyleImageDto> hairStyleImageDtoList});

  @override
  $HairStyleFilterDtoCopyWith<$Res> get hairStyleFilterDto;
}

/// @nodoc
class __$$StyleImageDtoImplCopyWithImpl<$Res>
    extends _$StyleImageDtoCopyWithImpl<$Res, _$StyleImageDtoImpl>
    implements _$$StyleImageDtoImplCopyWith<$Res> {
  __$$StyleImageDtoImplCopyWithImpl(
      _$StyleImageDtoImpl _value, $Res Function(_$StyleImageDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hairStyleFilterDto = null,
    Object? description = freezed,
    Object? hairStyleImageDtoList = null,
  }) {
    return _then(_$StyleImageDtoImpl(
      hairStyleFilterDto: null == hairStyleFilterDto
          ? _value.hairStyleFilterDto
          : hairStyleFilterDto // ignore: cast_nullable_to_non_nullable
              as HairStyleFilterDto,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      hairStyleImageDtoList: null == hairStyleImageDtoList
          ? _value._hairStyleImageDtoList
          : hairStyleImageDtoList // ignore: cast_nullable_to_non_nullable
              as List<HairStyleImageDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StyleImageDtoImpl implements _StyleImageDto {
  _$StyleImageDtoImpl(
      {required this.hairStyleFilterDto,
      required this.description,
      required final List<HairStyleImageDto> hairStyleImageDtoList})
      : _hairStyleImageDtoList = hairStyleImageDtoList;

  factory _$StyleImageDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StyleImageDtoImplFromJson(json);

  @override
  final HairStyleFilterDto hairStyleFilterDto;
  @override
  final String? description;
  final List<HairStyleImageDto> _hairStyleImageDtoList;
  @override
  List<HairStyleImageDto> get hairStyleImageDtoList {
    if (_hairStyleImageDtoList is EqualUnmodifiableListView)
      return _hairStyleImageDtoList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_hairStyleImageDtoList);
  }

  @override
  String toString() {
    return 'StyleImageDto(hairStyleFilterDto: $hairStyleFilterDto, description: $description, hairStyleImageDtoList: $hairStyleImageDtoList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StyleImageDtoImpl &&
            (identical(other.hairStyleFilterDto, hairStyleFilterDto) ||
                other.hairStyleFilterDto == hairStyleFilterDto) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality()
                .equals(other._hairStyleImageDtoList, _hairStyleImageDtoList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, hairStyleFilterDto, description,
      const DeepCollectionEquality().hash(_hairStyleImageDtoList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StyleImageDtoImplCopyWith<_$StyleImageDtoImpl> get copyWith =>
      __$$StyleImageDtoImplCopyWithImpl<_$StyleImageDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StyleImageDtoImplToJson(
      this,
    );
  }
}

abstract class _StyleImageDto implements StyleImageDto {
  factory _StyleImageDto(
          {required final HairStyleFilterDto hairStyleFilterDto,
          required final String? description,
          required final List<HairStyleImageDto> hairStyleImageDtoList}) =
      _$StyleImageDtoImpl;

  factory _StyleImageDto.fromJson(Map<String, dynamic> json) =
      _$StyleImageDtoImpl.fromJson;

  @override
  HairStyleFilterDto get hairStyleFilterDto;
  @override
  String? get description;
  @override
  List<HairStyleImageDto> get hairStyleImageDtoList;
  @override
  @JsonKey(ignore: true)
  _$$StyleImageDtoImplCopyWith<_$StyleImageDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
