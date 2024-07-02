// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_id_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeviceIdDto _$DeviceIdDtoFromJson(Map<String, dynamic> json) {
  return _DeviceIdDto.fromJson(json);
}

/// @nodoc
mixin _$DeviceIdDto {
  int get device_id => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeviceIdDtoCopyWith<DeviceIdDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceIdDtoCopyWith<$Res> {
  factory $DeviceIdDtoCopyWith(
          DeviceIdDto value, $Res Function(DeviceIdDto) then) =
      _$DeviceIdDtoCopyWithImpl<$Res, DeviceIdDto>;
  @useResult
  $Res call({int device_id});
}

/// @nodoc
class _$DeviceIdDtoCopyWithImpl<$Res, $Val extends DeviceIdDto>
    implements $DeviceIdDtoCopyWith<$Res> {
  _$DeviceIdDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? device_id = null,
  }) {
    return _then(_value.copyWith(
      device_id: null == device_id
          ? _value.device_id
          : device_id // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceIdDtoImplCopyWith<$Res>
    implements $DeviceIdDtoCopyWith<$Res> {
  factory _$$DeviceIdDtoImplCopyWith(
          _$DeviceIdDtoImpl value, $Res Function(_$DeviceIdDtoImpl) then) =
      __$$DeviceIdDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int device_id});
}

/// @nodoc
class __$$DeviceIdDtoImplCopyWithImpl<$Res>
    extends _$DeviceIdDtoCopyWithImpl<$Res, _$DeviceIdDtoImpl>
    implements _$$DeviceIdDtoImplCopyWith<$Res> {
  __$$DeviceIdDtoImplCopyWithImpl(
      _$DeviceIdDtoImpl _value, $Res Function(_$DeviceIdDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? device_id = null,
  }) {
    return _then(_$DeviceIdDtoImpl(
      device_id: null == device_id
          ? _value.device_id
          : device_id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceIdDtoImpl implements _DeviceIdDto {
  _$DeviceIdDtoImpl({required this.device_id});

  factory _$DeviceIdDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceIdDtoImplFromJson(json);

  @override
  final int device_id;

  @override
  String toString() {
    return 'DeviceIdDto(device_id: $device_id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceIdDtoImpl &&
            (identical(other.device_id, device_id) ||
                other.device_id == device_id));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, device_id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceIdDtoImplCopyWith<_$DeviceIdDtoImpl> get copyWith =>
      __$$DeviceIdDtoImplCopyWithImpl<_$DeviceIdDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceIdDtoImplToJson(
      this,
    );
  }
}

abstract class _DeviceIdDto implements DeviceIdDto {
  factory _DeviceIdDto({required final int device_id}) = _$DeviceIdDtoImpl;

  factory _DeviceIdDto.fromJson(Map<String, dynamic> json) =
      _$DeviceIdDtoImpl.fromJson;

  @override
  int get device_id;
  @override
  @JsonKey(ignore: true)
  _$$DeviceIdDtoImplCopyWith<_$DeviceIdDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
