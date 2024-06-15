// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'style_image_list_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StyleImageListDto _$StyleImageListDtoFromJson(Map<String, dynamic> json) {
  return _StyleImageListDto.fromJson(json);
}

/// @nodoc
mixin _$StyleImageListDto {
  List<StyleImageDto> get styleImageLists => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StyleImageListDtoCopyWith<StyleImageListDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StyleImageListDtoCopyWith<$Res> {
  factory $StyleImageListDtoCopyWith(
          StyleImageListDto value, $Res Function(StyleImageListDto) then) =
      _$StyleImageListDtoCopyWithImpl<$Res, StyleImageListDto>;
  @useResult
  $Res call({List<StyleImageDto> styleImageLists});
}

/// @nodoc
class _$StyleImageListDtoCopyWithImpl<$Res, $Val extends StyleImageListDto>
    implements $StyleImageListDtoCopyWith<$Res> {
  _$StyleImageListDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleImageLists = null,
  }) {
    return _then(_value.copyWith(
      styleImageLists: null == styleImageLists
          ? _value.styleImageLists
          : styleImageLists // ignore: cast_nullable_to_non_nullable
              as List<StyleImageDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StyleImageListDtoImplCopyWith<$Res>
    implements $StyleImageListDtoCopyWith<$Res> {
  factory _$$StyleImageListDtoImplCopyWith(_$StyleImageListDtoImpl value,
          $Res Function(_$StyleImageListDtoImpl) then) =
      __$$StyleImageListDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<StyleImageDto> styleImageLists});
}

/// @nodoc
class __$$StyleImageListDtoImplCopyWithImpl<$Res>
    extends _$StyleImageListDtoCopyWithImpl<$Res, _$StyleImageListDtoImpl>
    implements _$$StyleImageListDtoImplCopyWith<$Res> {
  __$$StyleImageListDtoImplCopyWithImpl(_$StyleImageListDtoImpl _value,
      $Res Function(_$StyleImageListDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleImageLists = null,
  }) {
    return _then(_$StyleImageListDtoImpl(
      styleImageLists: null == styleImageLists
          ? _value._styleImageLists
          : styleImageLists // ignore: cast_nullable_to_non_nullable
              as List<StyleImageDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StyleImageListDtoImpl implements _StyleImageListDto {
  _$StyleImageListDtoImpl({required final List<StyleImageDto> styleImageLists})
      : _styleImageLists = styleImageLists;

  factory _$StyleImageListDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StyleImageListDtoImplFromJson(json);

  final List<StyleImageDto> _styleImageLists;
  @override
  List<StyleImageDto> get styleImageLists {
    if (_styleImageLists is EqualUnmodifiableListView) return _styleImageLists;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_styleImageLists);
  }

  @override
  String toString() {
    return 'StyleImageListDto(styleImageLists: $styleImageLists)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StyleImageListDtoImpl &&
            const DeepCollectionEquality()
                .equals(other._styleImageLists, _styleImageLists));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_styleImageLists));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StyleImageListDtoImplCopyWith<_$StyleImageListDtoImpl> get copyWith =>
      __$$StyleImageListDtoImplCopyWithImpl<_$StyleImageListDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StyleImageListDtoImplToJson(
      this,
    );
  }
}

abstract class _StyleImageListDto implements StyleImageListDto {
  factory _StyleImageListDto(
          {required final List<StyleImageDto> styleImageLists}) =
      _$StyleImageListDtoImpl;

  factory _StyleImageListDto.fromJson(Map<String, dynamic> json) =
      _$StyleImageListDtoImpl.fromJson;

  @override
  List<StyleImageDto> get styleImageLists;
  @override
  @JsonKey(ignore: true)
  _$$StyleImageListDtoImplCopyWith<_$StyleImageListDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
