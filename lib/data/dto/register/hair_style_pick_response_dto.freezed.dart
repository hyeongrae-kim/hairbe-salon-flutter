// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hair_style_pick_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HairStylePickResponseDto _$HairStylePickResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _HairStylePickResponseDto.fromJson(json);
}

/// @nodoc
mixin _$HairStylePickResponseDto {
  List<HairStylePickDto> get styleList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HairStylePickResponseDtoCopyWith<HairStylePickResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HairStylePickResponseDtoCopyWith<$Res> {
  factory $HairStylePickResponseDtoCopyWith(HairStylePickResponseDto value,
          $Res Function(HairStylePickResponseDto) then) =
      _$HairStylePickResponseDtoCopyWithImpl<$Res, HairStylePickResponseDto>;
  @useResult
  $Res call({List<HairStylePickDto> styleList});
}

/// @nodoc
class _$HairStylePickResponseDtoCopyWithImpl<$Res,
        $Val extends HairStylePickResponseDto>
    implements $HairStylePickResponseDtoCopyWith<$Res> {
  _$HairStylePickResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleList = null,
  }) {
    return _then(_value.copyWith(
      styleList: null == styleList
          ? _value.styleList
          : styleList // ignore: cast_nullable_to_non_nullable
              as List<HairStylePickDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HairStylePickResponseDtoImplCopyWith<$Res>
    implements $HairStylePickResponseDtoCopyWith<$Res> {
  factory _$$HairStylePickResponseDtoImplCopyWith(
          _$HairStylePickResponseDtoImpl value,
          $Res Function(_$HairStylePickResponseDtoImpl) then) =
      __$$HairStylePickResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<HairStylePickDto> styleList});
}

/// @nodoc
class __$$HairStylePickResponseDtoImplCopyWithImpl<$Res>
    extends _$HairStylePickResponseDtoCopyWithImpl<$Res,
        _$HairStylePickResponseDtoImpl>
    implements _$$HairStylePickResponseDtoImplCopyWith<$Res> {
  __$$HairStylePickResponseDtoImplCopyWithImpl(
      _$HairStylePickResponseDtoImpl _value,
      $Res Function(_$HairStylePickResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleList = null,
  }) {
    return _then(_$HairStylePickResponseDtoImpl(
      styleList: null == styleList
          ? _value._styleList
          : styleList // ignore: cast_nullable_to_non_nullable
              as List<HairStylePickDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HairStylePickResponseDtoImpl implements _HairStylePickResponseDto {
  _$HairStylePickResponseDtoImpl(
      {required final List<HairStylePickDto> styleList})
      : _styleList = styleList;

  factory _$HairStylePickResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$HairStylePickResponseDtoImplFromJson(json);

  final List<HairStylePickDto> _styleList;
  @override
  List<HairStylePickDto> get styleList {
    if (_styleList is EqualUnmodifiableListView) return _styleList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_styleList);
  }

  @override
  String toString() {
    return 'HairStylePickResponseDto(styleList: $styleList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HairStylePickResponseDtoImpl &&
            const DeepCollectionEquality()
                .equals(other._styleList, _styleList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_styleList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HairStylePickResponseDtoImplCopyWith<_$HairStylePickResponseDtoImpl>
      get copyWith => __$$HairStylePickResponseDtoImplCopyWithImpl<
          _$HairStylePickResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HairStylePickResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _HairStylePickResponseDto implements HairStylePickResponseDto {
  factory _HairStylePickResponseDto(
          {required final List<HairStylePickDto> styleList}) =
      _$HairStylePickResponseDtoImpl;

  factory _HairStylePickResponseDto.fromJson(Map<String, dynamic> json) =
      _$HairStylePickResponseDtoImpl.fromJson;

  @override
  List<HairStylePickDto> get styleList;
  @override
  @JsonKey(ignore: true)
  _$$HairStylePickResponseDtoImplCopyWith<_$HairStylePickResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
