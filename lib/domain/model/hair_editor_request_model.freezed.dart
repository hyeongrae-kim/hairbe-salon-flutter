// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hair_editor_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HairEditorRequestModel _$HairEditorRequestModelFromJson(
    Map<String, dynamic> json) {
  return _HairEditorRequestModel.fromJson(json);
}

/// @nodoc
mixin _$HairEditorRequestModel {
  String get imgName => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;
  String get gender => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HairEditorRequestModelCopyWith<HairEditorRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HairEditorRequestModelCopyWith<$Res> {
  factory $HairEditorRequestModelCopyWith(HairEditorRequestModel value,
          $Res Function(HairEditorRequestModel) then) =
      _$HairEditorRequestModelCopyWithImpl<$Res, HairEditorRequestModel>;
  @useResult
  $Res call({String imgName, String userName, String token, String gender});
}

/// @nodoc
class _$HairEditorRequestModelCopyWithImpl<$Res,
        $Val extends HairEditorRequestModel>
    implements $HairEditorRequestModelCopyWith<$Res> {
  _$HairEditorRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imgName = null,
    Object? userName = null,
    Object? token = null,
    Object? gender = null,
  }) {
    return _then(_value.copyWith(
      imgName: null == imgName
          ? _value.imgName
          : imgName // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HairEditorRequestModelImplCopyWith<$Res>
    implements $HairEditorRequestModelCopyWith<$Res> {
  factory _$$HairEditorRequestModelImplCopyWith(
          _$HairEditorRequestModelImpl value,
          $Res Function(_$HairEditorRequestModelImpl) then) =
      __$$HairEditorRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String imgName, String userName, String token, String gender});
}

/// @nodoc
class __$$HairEditorRequestModelImplCopyWithImpl<$Res>
    extends _$HairEditorRequestModelCopyWithImpl<$Res,
        _$HairEditorRequestModelImpl>
    implements _$$HairEditorRequestModelImplCopyWith<$Res> {
  __$$HairEditorRequestModelImplCopyWithImpl(
      _$HairEditorRequestModelImpl _value,
      $Res Function(_$HairEditorRequestModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imgName = null,
    Object? userName = null,
    Object? token = null,
    Object? gender = null,
  }) {
    return _then(_$HairEditorRequestModelImpl(
      imgName: null == imgName
          ? _value.imgName
          : imgName // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HairEditorRequestModelImpl implements _HairEditorRequestModel {
  _$HairEditorRequestModelImpl(
      {required this.imgName,
      required this.userName,
      required this.token,
      required this.gender});

  factory _$HairEditorRequestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HairEditorRequestModelImplFromJson(json);

  @override
  final String imgName;
  @override
  final String userName;
  @override
  final String token;
  @override
  final String gender;

  @override
  String toString() {
    return 'HairEditorRequestModel(imgName: $imgName, userName: $userName, token: $token, gender: $gender)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HairEditorRequestModelImpl &&
            (identical(other.imgName, imgName) || other.imgName == imgName) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.gender, gender) || other.gender == gender));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, imgName, userName, token, gender);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HairEditorRequestModelImplCopyWith<_$HairEditorRequestModelImpl>
      get copyWith => __$$HairEditorRequestModelImplCopyWithImpl<
          _$HairEditorRequestModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HairEditorRequestModelImplToJson(
      this,
    );
  }
}

abstract class _HairEditorRequestModel implements HairEditorRequestModel {
  factory _HairEditorRequestModel(
      {required final String imgName,
      required final String userName,
      required final String token,
      required final String gender}) = _$HairEditorRequestModelImpl;

  factory _HairEditorRequestModel.fromJson(Map<String, dynamic> json) =
      _$HairEditorRequestModelImpl.fromJson;

  @override
  String get imgName;
  @override
  String get userName;
  @override
  String get token;
  @override
  String get gender;
  @override
  @JsonKey(ignore: true)
  _$$HairEditorRequestModelImplCopyWith<_$HairEditorRequestModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
