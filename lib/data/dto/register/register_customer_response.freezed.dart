// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'register_customer_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RegisterCustomerResponse _$RegisterCustomerResponseFromJson(
    Map<String, dynamic> json) {
  return _RegisterCustomerResponse.fromJson(json);
}

/// @nodoc
mixin _$RegisterCustomerResponse {
  int get customerId => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  int get eta => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RegisterCustomerResponseCopyWith<RegisterCustomerResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RegisterCustomerResponseCopyWith<$Res> {
  factory $RegisterCustomerResponseCopyWith(RegisterCustomerResponse value,
          $Res Function(RegisterCustomerResponse) then) =
      _$RegisterCustomerResponseCopyWithImpl<$Res, RegisterCustomerResponse>;
  @useResult
  $Res call({int customerId, String message, int eta});
}

/// @nodoc
class _$RegisterCustomerResponseCopyWithImpl<$Res,
        $Val extends RegisterCustomerResponse>
    implements $RegisterCustomerResponseCopyWith<$Res> {
  _$RegisterCustomerResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? message = null,
    Object? eta = null,
  }) {
    return _then(_value.copyWith(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      eta: null == eta
          ? _value.eta
          : eta // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RegisterCustomerResponseImplCopyWith<$Res>
    implements $RegisterCustomerResponseCopyWith<$Res> {
  factory _$$RegisterCustomerResponseImplCopyWith(
          _$RegisterCustomerResponseImpl value,
          $Res Function(_$RegisterCustomerResponseImpl) then) =
      __$$RegisterCustomerResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int customerId, String message, int eta});
}

/// @nodoc
class __$$RegisterCustomerResponseImplCopyWithImpl<$Res>
    extends _$RegisterCustomerResponseCopyWithImpl<$Res,
        _$RegisterCustomerResponseImpl>
    implements _$$RegisterCustomerResponseImplCopyWith<$Res> {
  __$$RegisterCustomerResponseImplCopyWithImpl(
      _$RegisterCustomerResponseImpl _value,
      $Res Function(_$RegisterCustomerResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? message = null,
    Object? eta = null,
  }) {
    return _then(_$RegisterCustomerResponseImpl(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      eta: null == eta
          ? _value.eta
          : eta // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RegisterCustomerResponseImpl implements _RegisterCustomerResponse {
  _$RegisterCustomerResponseImpl(
      {required this.customerId, required this.message, required this.eta});

  factory _$RegisterCustomerResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$RegisterCustomerResponseImplFromJson(json);

  @override
  final int customerId;
  @override
  final String message;
  @override
  final int eta;

  @override
  String toString() {
    return 'RegisterCustomerResponse(customerId: $customerId, message: $message, eta: $eta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegisterCustomerResponseImpl &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.eta, eta) || other.eta == eta));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, customerId, message, eta);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RegisterCustomerResponseImplCopyWith<_$RegisterCustomerResponseImpl>
      get copyWith => __$$RegisterCustomerResponseImplCopyWithImpl<
          _$RegisterCustomerResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RegisterCustomerResponseImplToJson(
      this,
    );
  }
}

abstract class _RegisterCustomerResponse implements RegisterCustomerResponse {
  factory _RegisterCustomerResponse(
      {required final int customerId,
      required final String message,
      required final int eta}) = _$RegisterCustomerResponseImpl;

  factory _RegisterCustomerResponse.fromJson(Map<String, dynamic> json) =
      _$RegisterCustomerResponseImpl.fromJson;

  @override
  int get customerId;
  @override
  String get message;
  @override
  int get eta;
  @override
  @JsonKey(ignore: true)
  _$$RegisterCustomerResponseImplCopyWith<_$RegisterCustomerResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
