// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'style_image_row_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StyleImageRowDto _$StyleImageRowDtoFromJson(Map<String, dynamic> json) {
  return _StyleImageRowDto.fromJson(json);
}

/// @nodoc
mixin _$StyleImageRowDto {
  List<HairStyleCriteriaDto> get hairStyleCriteria =>
      throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<ImageDataDto> get imageDataList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StyleImageRowDtoCopyWith<StyleImageRowDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StyleImageRowDtoCopyWith<$Res> {
  factory $StyleImageRowDtoCopyWith(
          StyleImageRowDto value, $Res Function(StyleImageRowDto) then) =
      _$StyleImageRowDtoCopyWithImpl<$Res, StyleImageRowDto>;
  @useResult
  $Res call(
      {List<HairStyleCriteriaDto> hairStyleCriteria,
      String? description,
      List<ImageDataDto> imageDataList});
}

/// @nodoc
class _$StyleImageRowDtoCopyWithImpl<$Res, $Val extends StyleImageRowDto>
    implements $StyleImageRowDtoCopyWith<$Res> {
  _$StyleImageRowDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hairStyleCriteria = null,
    Object? description = freezed,
    Object? imageDataList = null,
  }) {
    return _then(_value.copyWith(
      hairStyleCriteria: null == hairStyleCriteria
          ? _value.hairStyleCriteria
          : hairStyleCriteria // ignore: cast_nullable_to_non_nullable
              as List<HairStyleCriteriaDto>,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imageDataList: null == imageDataList
          ? _value.imageDataList
          : imageDataList // ignore: cast_nullable_to_non_nullable
              as List<ImageDataDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StyleImageRowDtoImplCopyWith<$Res>
    implements $StyleImageRowDtoCopyWith<$Res> {
  factory _$$StyleImageRowDtoImplCopyWith(_$StyleImageRowDtoImpl value,
          $Res Function(_$StyleImageRowDtoImpl) then) =
      __$$StyleImageRowDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<HairStyleCriteriaDto> hairStyleCriteria,
      String? description,
      List<ImageDataDto> imageDataList});
}

/// @nodoc
class __$$StyleImageRowDtoImplCopyWithImpl<$Res>
    extends _$StyleImageRowDtoCopyWithImpl<$Res, _$StyleImageRowDtoImpl>
    implements _$$StyleImageRowDtoImplCopyWith<$Res> {
  __$$StyleImageRowDtoImplCopyWithImpl(_$StyleImageRowDtoImpl _value,
      $Res Function(_$StyleImageRowDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hairStyleCriteria = null,
    Object? description = freezed,
    Object? imageDataList = null,
  }) {
    return _then(_$StyleImageRowDtoImpl(
      hairStyleCriteria: null == hairStyleCriteria
          ? _value._hairStyleCriteria
          : hairStyleCriteria // ignore: cast_nullable_to_non_nullable
              as List<HairStyleCriteriaDto>,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imageDataList: null == imageDataList
          ? _value._imageDataList
          : imageDataList // ignore: cast_nullable_to_non_nullable
              as List<ImageDataDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StyleImageRowDtoImpl implements _StyleImageRowDto {
  _$StyleImageRowDtoImpl(
      {required final List<HairStyleCriteriaDto> hairStyleCriteria,
      required this.description,
      required final List<ImageDataDto> imageDataList})
      : _hairStyleCriteria = hairStyleCriteria,
        _imageDataList = imageDataList;

  factory _$StyleImageRowDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StyleImageRowDtoImplFromJson(json);

  final List<HairStyleCriteriaDto> _hairStyleCriteria;
  @override
  List<HairStyleCriteriaDto> get hairStyleCriteria {
    if (_hairStyleCriteria is EqualUnmodifiableListView)
      return _hairStyleCriteria;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_hairStyleCriteria);
  }

  @override
  final String? description;
  final List<ImageDataDto> _imageDataList;
  @override
  List<ImageDataDto> get imageDataList {
    if (_imageDataList is EqualUnmodifiableListView) return _imageDataList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_imageDataList);
  }

  @override
  String toString() {
    return 'StyleImageRowDto(hairStyleCriteria: $hairStyleCriteria, description: $description, imageDataList: $imageDataList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StyleImageRowDtoImpl &&
            const DeepCollectionEquality()
                .equals(other._hairStyleCriteria, _hairStyleCriteria) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality()
                .equals(other._imageDataList, _imageDataList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_hairStyleCriteria),
      description,
      const DeepCollectionEquality().hash(_imageDataList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StyleImageRowDtoImplCopyWith<_$StyleImageRowDtoImpl> get copyWith =>
      __$$StyleImageRowDtoImplCopyWithImpl<_$StyleImageRowDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StyleImageRowDtoImplToJson(
      this,
    );
  }
}

abstract class _StyleImageRowDto implements StyleImageRowDto {
  factory _StyleImageRowDto(
          {required final List<HairStyleCriteriaDto> hairStyleCriteria,
          required final String? description,
          required final List<ImageDataDto> imageDataList}) =
      _$StyleImageRowDtoImpl;

  factory _StyleImageRowDto.fromJson(Map<String, dynamic> json) =
      _$StyleImageRowDtoImpl.fromJson;

  @override
  List<HairStyleCriteriaDto> get hairStyleCriteria;
  @override
  String? get description;
  @override
  List<ImageDataDto> get imageDataList;
  @override
  @JsonKey(ignore: true)
  _$$StyleImageRowDtoImplCopyWith<_$StyleImageRowDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
