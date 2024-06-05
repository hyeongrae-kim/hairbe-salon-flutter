// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'magazine_home_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MagazineHomeResponseDto _$MagazineHomeResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _MagazineHomeResponseDto.fromJson(json);
}

/// @nodoc
mixin _$MagazineHomeResponseDto {
  List<StyleImageRowDto> get styleImageRows =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MagazineHomeResponseDtoCopyWith<MagazineHomeResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MagazineHomeResponseDtoCopyWith<$Res> {
  factory $MagazineHomeResponseDtoCopyWith(MagazineHomeResponseDto value,
          $Res Function(MagazineHomeResponseDto) then) =
      _$MagazineHomeResponseDtoCopyWithImpl<$Res, MagazineHomeResponseDto>;
  @useResult
  $Res call({List<StyleImageRowDto> styleImageRows});
}

/// @nodoc
class _$MagazineHomeResponseDtoCopyWithImpl<$Res,
        $Val extends MagazineHomeResponseDto>
    implements $MagazineHomeResponseDtoCopyWith<$Res> {
  _$MagazineHomeResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleImageRows = null,
  }) {
    return _then(_value.copyWith(
      styleImageRows: null == styleImageRows
          ? _value.styleImageRows
          : styleImageRows // ignore: cast_nullable_to_non_nullable
              as List<StyleImageRowDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MagazineHomeResponseDtoImplCopyWith<$Res>
    implements $MagazineHomeResponseDtoCopyWith<$Res> {
  factory _$$MagazineHomeResponseDtoImplCopyWith(
          _$MagazineHomeResponseDtoImpl value,
          $Res Function(_$MagazineHomeResponseDtoImpl) then) =
      __$$MagazineHomeResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<StyleImageRowDto> styleImageRows});
}

/// @nodoc
class __$$MagazineHomeResponseDtoImplCopyWithImpl<$Res>
    extends _$MagazineHomeResponseDtoCopyWithImpl<$Res,
        _$MagazineHomeResponseDtoImpl>
    implements _$$MagazineHomeResponseDtoImplCopyWith<$Res> {
  __$$MagazineHomeResponseDtoImplCopyWithImpl(
      _$MagazineHomeResponseDtoImpl _value,
      $Res Function(_$MagazineHomeResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleImageRows = null,
  }) {
    return _then(_$MagazineHomeResponseDtoImpl(
      styleImageRows: null == styleImageRows
          ? _value._styleImageRows
          : styleImageRows // ignore: cast_nullable_to_non_nullable
              as List<StyleImageRowDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MagazineHomeResponseDtoImpl implements _MagazineHomeResponseDto {
  _$MagazineHomeResponseDtoImpl(
      {required final List<StyleImageRowDto> styleImageRows})
      : _styleImageRows = styleImageRows;

  factory _$MagazineHomeResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$MagazineHomeResponseDtoImplFromJson(json);

  final List<StyleImageRowDto> _styleImageRows;
  @override
  List<StyleImageRowDto> get styleImageRows {
    if (_styleImageRows is EqualUnmodifiableListView) return _styleImageRows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_styleImageRows);
  }

  @override
  String toString() {
    return 'MagazineHomeResponseDto(styleImageRows: $styleImageRows)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MagazineHomeResponseDtoImpl &&
            const DeepCollectionEquality()
                .equals(other._styleImageRows, _styleImageRows));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_styleImageRows));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MagazineHomeResponseDtoImplCopyWith<_$MagazineHomeResponseDtoImpl>
      get copyWith => __$$MagazineHomeResponseDtoImplCopyWithImpl<
          _$MagazineHomeResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MagazineHomeResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _MagazineHomeResponseDto implements MagazineHomeResponseDto {
  factory _MagazineHomeResponseDto(
          {required final List<StyleImageRowDto> styleImageRows}) =
      _$MagazineHomeResponseDtoImpl;

  factory _MagazineHomeResponseDto.fromJson(Map<String, dynamic> json) =
      _$MagazineHomeResponseDtoImpl.fromJson;

  @override
  List<StyleImageRowDto> get styleImageRows;
  @override
  @JsonKey(ignore: true)
  _$$MagazineHomeResponseDtoImplCopyWith<_$MagazineHomeResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
