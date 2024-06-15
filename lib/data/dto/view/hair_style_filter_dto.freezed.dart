// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hair_style_filter_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HairStyleFilterDto _$HairStyleFilterDtoFromJson(Map<String, dynamic> json) {
  return _HairStyleFilterDto.fromJson(json);
}

/// @nodoc
mixin _$HairStyleFilterDto {
  String? get cut => throw _privateConstructorUsedError;
  String? get perm => throw _privateConstructorUsedError;
  String? get styling => throw _privateConstructorUsedError;
  String? get length => throw _privateConstructorUsedError;
  String? get bangs => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HairStyleFilterDtoCopyWith<HairStyleFilterDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HairStyleFilterDtoCopyWith<$Res> {
  factory $HairStyleFilterDtoCopyWith(
          HairStyleFilterDto value, $Res Function(HairStyleFilterDto) then) =
      _$HairStyleFilterDtoCopyWithImpl<$Res, HairStyleFilterDto>;
  @useResult
  $Res call(
      {String? cut,
      String? perm,
      String? styling,
      String? length,
      String? bangs,
      String? color});
}

/// @nodoc
class _$HairStyleFilterDtoCopyWithImpl<$Res, $Val extends HairStyleFilterDto>
    implements $HairStyleFilterDtoCopyWith<$Res> {
  _$HairStyleFilterDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cut = freezed,
    Object? perm = freezed,
    Object? styling = freezed,
    Object? length = freezed,
    Object? bangs = freezed,
    Object? color = freezed,
  }) {
    return _then(_value.copyWith(
      cut: freezed == cut
          ? _value.cut
          : cut // ignore: cast_nullable_to_non_nullable
              as String?,
      perm: freezed == perm
          ? _value.perm
          : perm // ignore: cast_nullable_to_non_nullable
              as String?,
      styling: freezed == styling
          ? _value.styling
          : styling // ignore: cast_nullable_to_non_nullable
              as String?,
      length: freezed == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as String?,
      bangs: freezed == bangs
          ? _value.bangs
          : bangs // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HairStyleFilterDtoImplCopyWith<$Res>
    implements $HairStyleFilterDtoCopyWith<$Res> {
  factory _$$HairStyleFilterDtoImplCopyWith(_$HairStyleFilterDtoImpl value,
          $Res Function(_$HairStyleFilterDtoImpl) then) =
      __$$HairStyleFilterDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? cut,
      String? perm,
      String? styling,
      String? length,
      String? bangs,
      String? color});
}

/// @nodoc
class __$$HairStyleFilterDtoImplCopyWithImpl<$Res>
    extends _$HairStyleFilterDtoCopyWithImpl<$Res, _$HairStyleFilterDtoImpl>
    implements _$$HairStyleFilterDtoImplCopyWith<$Res> {
  __$$HairStyleFilterDtoImplCopyWithImpl(_$HairStyleFilterDtoImpl _value,
      $Res Function(_$HairStyleFilterDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cut = freezed,
    Object? perm = freezed,
    Object? styling = freezed,
    Object? length = freezed,
    Object? bangs = freezed,
    Object? color = freezed,
  }) {
    return _then(_$HairStyleFilterDtoImpl(
      cut: freezed == cut
          ? _value.cut
          : cut // ignore: cast_nullable_to_non_nullable
              as String?,
      perm: freezed == perm
          ? _value.perm
          : perm // ignore: cast_nullable_to_non_nullable
              as String?,
      styling: freezed == styling
          ? _value.styling
          : styling // ignore: cast_nullable_to_non_nullable
              as String?,
      length: freezed == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as String?,
      bangs: freezed == bangs
          ? _value.bangs
          : bangs // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HairStyleFilterDtoImpl implements _HairStyleFilterDto {
  _$HairStyleFilterDtoImpl(
      {required this.cut,
      required this.perm,
      required this.styling,
      required this.length,
      required this.bangs,
      required this.color});

  factory _$HairStyleFilterDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$HairStyleFilterDtoImplFromJson(json);

  @override
  final String? cut;
  @override
  final String? perm;
  @override
  final String? styling;
  @override
  final String? length;
  @override
  final String? bangs;
  @override
  final String? color;

  @override
  String toString() {
    return 'HairStyleFilterDto(cut: $cut, perm: $perm, styling: $styling, length: $length, bangs: $bangs, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HairStyleFilterDtoImpl &&
            (identical(other.cut, cut) || other.cut == cut) &&
            (identical(other.perm, perm) || other.perm == perm) &&
            (identical(other.styling, styling) || other.styling == styling) &&
            (identical(other.length, length) || other.length == length) &&
            (identical(other.bangs, bangs) || other.bangs == bangs) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, cut, perm, styling, length, bangs, color);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HairStyleFilterDtoImplCopyWith<_$HairStyleFilterDtoImpl> get copyWith =>
      __$$HairStyleFilterDtoImplCopyWithImpl<_$HairStyleFilterDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HairStyleFilterDtoImplToJson(
      this,
    );
  }
}

abstract class _HairStyleFilterDto implements HairStyleFilterDto {
  factory _HairStyleFilterDto(
      {required final String? cut,
      required final String? perm,
      required final String? styling,
      required final String? length,
      required final String? bangs,
      required final String? color}) = _$HairStyleFilterDtoImpl;

  factory _HairStyleFilterDto.fromJson(Map<String, dynamic> json) =
      _$HairStyleFilterDtoImpl.fromJson;

  @override
  String? get cut;
  @override
  String? get perm;
  @override
  String? get styling;
  @override
  String? get length;
  @override
  String? get bangs;
  @override
  String? get color;
  @override
  @JsonKey(ignore: true)
  _$$HairStyleFilterDtoImplCopyWith<_$HairStyleFilterDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
