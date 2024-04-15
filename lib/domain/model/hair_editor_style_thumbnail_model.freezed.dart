// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hair_editor_style_thumbnail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HairEditorStyleThumbnailModel _$HairEditorStyleThumbnailModelFromJson(
    Map<String, dynamic> json) {
  return _HairEditorStyleThumbnailModel.fromJson(json);
}

/// @nodoc
mixin _$HairEditorStyleThumbnailModel {
  String get thumbnailPath => throw _privateConstructorUsedError;
  String get imgName => throw _privateConstructorUsedError;
  HairGenerationType get type => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HairEditorStyleThumbnailModelCopyWith<HairEditorStyleThumbnailModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HairEditorStyleThumbnailModelCopyWith<$Res> {
  factory $HairEditorStyleThumbnailModelCopyWith(
          HairEditorStyleThumbnailModel value,
          $Res Function(HairEditorStyleThumbnailModel) then) =
      _$HairEditorStyleThumbnailModelCopyWithImpl<$Res,
          HairEditorStyleThumbnailModel>;
  @useResult
  $Res call({String thumbnailPath, String imgName, HairGenerationType type});
}

/// @nodoc
class _$HairEditorStyleThumbnailModelCopyWithImpl<$Res,
        $Val extends HairEditorStyleThumbnailModel>
    implements $HairEditorStyleThumbnailModelCopyWith<$Res> {
  _$HairEditorStyleThumbnailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? thumbnailPath = null,
    Object? imgName = null,
    Object? type = null,
  }) {
    return _then(_value.copyWith(
      thumbnailPath: null == thumbnailPath
          ? _value.thumbnailPath
          : thumbnailPath // ignore: cast_nullable_to_non_nullable
              as String,
      imgName: null == imgName
          ? _value.imgName
          : imgName // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as HairGenerationType,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HairEditorStyleThumbnailModelImplCopyWith<$Res>
    implements $HairEditorStyleThumbnailModelCopyWith<$Res> {
  factory _$$HairEditorStyleThumbnailModelImplCopyWith(
          _$HairEditorStyleThumbnailModelImpl value,
          $Res Function(_$HairEditorStyleThumbnailModelImpl) then) =
      __$$HairEditorStyleThumbnailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String thumbnailPath, String imgName, HairGenerationType type});
}

/// @nodoc
class __$$HairEditorStyleThumbnailModelImplCopyWithImpl<$Res>
    extends _$HairEditorStyleThumbnailModelCopyWithImpl<$Res,
        _$HairEditorStyleThumbnailModelImpl>
    implements _$$HairEditorStyleThumbnailModelImplCopyWith<$Res> {
  __$$HairEditorStyleThumbnailModelImplCopyWithImpl(
      _$HairEditorStyleThumbnailModelImpl _value,
      $Res Function(_$HairEditorStyleThumbnailModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? thumbnailPath = null,
    Object? imgName = null,
    Object? type = null,
  }) {
    return _then(_$HairEditorStyleThumbnailModelImpl(
      thumbnailPath: null == thumbnailPath
          ? _value.thumbnailPath
          : thumbnailPath // ignore: cast_nullable_to_non_nullable
              as String,
      imgName: null == imgName
          ? _value.imgName
          : imgName // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as HairGenerationType,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HairEditorStyleThumbnailModelImpl
    implements _HairEditorStyleThumbnailModel {
  _$HairEditorStyleThumbnailModelImpl(
      {required this.thumbnailPath, required this.imgName, required this.type});

  factory _$HairEditorStyleThumbnailModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$HairEditorStyleThumbnailModelImplFromJson(json);

  @override
  final String thumbnailPath;
  @override
  final String imgName;
  @override
  final HairGenerationType type;

  @override
  String toString() {
    return 'HairEditorStyleThumbnailModel(thumbnailPath: $thumbnailPath, imgName: $imgName, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HairEditorStyleThumbnailModelImpl &&
            (identical(other.thumbnailPath, thumbnailPath) ||
                other.thumbnailPath == thumbnailPath) &&
            (identical(other.imgName, imgName) || other.imgName == imgName) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, thumbnailPath, imgName, type);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HairEditorStyleThumbnailModelImplCopyWith<
          _$HairEditorStyleThumbnailModelImpl>
      get copyWith => __$$HairEditorStyleThumbnailModelImplCopyWithImpl<
          _$HairEditorStyleThumbnailModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HairEditorStyleThumbnailModelImplToJson(
      this,
    );
  }
}

abstract class _HairEditorStyleThumbnailModel
    implements HairEditorStyleThumbnailModel {
  factory _HairEditorStyleThumbnailModel(
          {required final String thumbnailPath,
          required final String imgName,
          required final HairGenerationType type}) =
      _$HairEditorStyleThumbnailModelImpl;

  factory _HairEditorStyleThumbnailModel.fromJson(Map<String, dynamic> json) =
      _$HairEditorStyleThumbnailModelImpl.fromJson;

  @override
  String get thumbnailPath;
  @override
  String get imgName;
  @override
  HairGenerationType get type;
  @override
  @JsonKey(ignore: true)
  _$$HairEditorStyleThumbnailModelImplCopyWith<
          _$HairEditorStyleThumbnailModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
