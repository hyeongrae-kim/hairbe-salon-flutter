// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hair_styles_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HairStylesDto _$HairStylesDtoFromJson(Map<String, dynamic> json) {
  return _HairStylesDto.fromJson(json);
}

/// @nodoc
mixin _$HairStylesDto {
  String get category => throw _privateConstructorUsedError;
  List<HairStyleDto> get styleList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HairStylesDtoCopyWith<HairStylesDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HairStylesDtoCopyWith<$Res> {
  factory $HairStylesDtoCopyWith(
          HairStylesDto value, $Res Function(HairStylesDto) then) =
      _$HairStylesDtoCopyWithImpl<$Res, HairStylesDto>;
  @useResult
  $Res call({String category, List<HairStyleDto> styleList});
}

/// @nodoc
class _$HairStylesDtoCopyWithImpl<$Res, $Val extends HairStylesDto>
    implements $HairStylesDtoCopyWith<$Res> {
  _$HairStylesDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? styleList = null,
  }) {
    return _then(_value.copyWith(
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      styleList: null == styleList
          ? _value.styleList
          : styleList // ignore: cast_nullable_to_non_nullable
              as List<HairStyleDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HairStylesDtoImplCopyWith<$Res>
    implements $HairStylesDtoCopyWith<$Res> {
  factory _$$HairStylesDtoImplCopyWith(
          _$HairStylesDtoImpl value, $Res Function(_$HairStylesDtoImpl) then) =
      __$$HairStylesDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String category, List<HairStyleDto> styleList});
}

/// @nodoc
class __$$HairStylesDtoImplCopyWithImpl<$Res>
    extends _$HairStylesDtoCopyWithImpl<$Res, _$HairStylesDtoImpl>
    implements _$$HairStylesDtoImplCopyWith<$Res> {
  __$$HairStylesDtoImplCopyWithImpl(
      _$HairStylesDtoImpl _value, $Res Function(_$HairStylesDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? styleList = null,
  }) {
    return _then(_$HairStylesDtoImpl(
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      styleList: null == styleList
          ? _value._styleList
          : styleList // ignore: cast_nullable_to_non_nullable
              as List<HairStyleDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HairStylesDtoImpl implements _HairStylesDto {
  _$HairStylesDtoImpl(
      {required this.category, required final List<HairStyleDto> styleList})
      : _styleList = styleList;

  factory _$HairStylesDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$HairStylesDtoImplFromJson(json);

  @override
  final String category;
  final List<HairStyleDto> _styleList;
  @override
  List<HairStyleDto> get styleList {
    if (_styleList is EqualUnmodifiableListView) return _styleList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_styleList);
  }

  @override
  String toString() {
    return 'HairStylesDto(category: $category, styleList: $styleList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HairStylesDtoImpl &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality()
                .equals(other._styleList, _styleList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, category, const DeepCollectionEquality().hash(_styleList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HairStylesDtoImplCopyWith<_$HairStylesDtoImpl> get copyWith =>
      __$$HairStylesDtoImplCopyWithImpl<_$HairStylesDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HairStylesDtoImplToJson(
      this,
    );
  }
}

abstract class _HairStylesDto implements HairStylesDto {
  factory _HairStylesDto(
      {required final String category,
      required final List<HairStyleDto> styleList}) = _$HairStylesDtoImpl;

  factory _HairStylesDto.fromJson(Map<String, dynamic> json) =
      _$HairStylesDtoImpl.fromJson;

  @override
  String get category;
  @override
  List<HairStyleDto> get styleList;
  @override
  @JsonKey(ignore: true)
  _$$HairStylesDtoImplCopyWith<_$HairStylesDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
