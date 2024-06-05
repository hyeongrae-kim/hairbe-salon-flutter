// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hair_style_criteria_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HairStyleCriteriaDto _$HairStyleCriteriaDtoFromJson(Map<String, dynamic> json) {
  return _HairStyleCriteriaDto.fromJson(json);
}

/// @nodoc
mixin _$HairStyleCriteriaDto {
  String get categoryName => throw _privateConstructorUsedError;
  String get styleName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HairStyleCriteriaDtoCopyWith<HairStyleCriteriaDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HairStyleCriteriaDtoCopyWith<$Res> {
  factory $HairStyleCriteriaDtoCopyWith(HairStyleCriteriaDto value,
          $Res Function(HairStyleCriteriaDto) then) =
      _$HairStyleCriteriaDtoCopyWithImpl<$Res, HairStyleCriteriaDto>;
  @useResult
  $Res call({String categoryName, String styleName});
}

/// @nodoc
class _$HairStyleCriteriaDtoCopyWithImpl<$Res,
        $Val extends HairStyleCriteriaDto>
    implements $HairStyleCriteriaDtoCopyWith<$Res> {
  _$HairStyleCriteriaDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryName = null,
    Object? styleName = null,
  }) {
    return _then(_value.copyWith(
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
      styleName: null == styleName
          ? _value.styleName
          : styleName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HairStyleCriteriaDtoImplCopyWith<$Res>
    implements $HairStyleCriteriaDtoCopyWith<$Res> {
  factory _$$HairStyleCriteriaDtoImplCopyWith(_$HairStyleCriteriaDtoImpl value,
          $Res Function(_$HairStyleCriteriaDtoImpl) then) =
      __$$HairStyleCriteriaDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String categoryName, String styleName});
}

/// @nodoc
class __$$HairStyleCriteriaDtoImplCopyWithImpl<$Res>
    extends _$HairStyleCriteriaDtoCopyWithImpl<$Res, _$HairStyleCriteriaDtoImpl>
    implements _$$HairStyleCriteriaDtoImplCopyWith<$Res> {
  __$$HairStyleCriteriaDtoImplCopyWithImpl(_$HairStyleCriteriaDtoImpl _value,
      $Res Function(_$HairStyleCriteriaDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryName = null,
    Object? styleName = null,
  }) {
    return _then(_$HairStyleCriteriaDtoImpl(
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
      styleName: null == styleName
          ? _value.styleName
          : styleName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HairStyleCriteriaDtoImpl implements _HairStyleCriteriaDto {
  _$HairStyleCriteriaDtoImpl(
      {required this.categoryName, required this.styleName});

  factory _$HairStyleCriteriaDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$HairStyleCriteriaDtoImplFromJson(json);

  @override
  final String categoryName;
  @override
  final String styleName;

  @override
  String toString() {
    return 'HairStyleCriteriaDto(categoryName: $categoryName, styleName: $styleName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HairStyleCriteriaDtoImpl &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.styleName, styleName) ||
                other.styleName == styleName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, categoryName, styleName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HairStyleCriteriaDtoImplCopyWith<_$HairStyleCriteriaDtoImpl>
      get copyWith =>
          __$$HairStyleCriteriaDtoImplCopyWithImpl<_$HairStyleCriteriaDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HairStyleCriteriaDtoImplToJson(
      this,
    );
  }
}

abstract class _HairStyleCriteriaDto implements HairStyleCriteriaDto {
  factory _HairStyleCriteriaDto(
      {required final String categoryName,
      required final String styleName}) = _$HairStyleCriteriaDtoImpl;

  factory _HairStyleCriteriaDto.fromJson(Map<String, dynamic> json) =
      _$HairStyleCriteriaDtoImpl.fromJson;

  @override
  String get categoryName;
  @override
  String get styleName;
  @override
  @JsonKey(ignore: true)
  _$$HairStyleCriteriaDtoImplCopyWith<_$HairStyleCriteriaDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
