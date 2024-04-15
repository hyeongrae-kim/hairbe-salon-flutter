// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hair_editor_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HairEditorState {
  List<String> get thumbnailPathList => throw _privateConstructorUsedError;
  String? get originalCameraImgPath => throw _privateConstructorUsedError;
  String? get originalAssetImgPath => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $HairEditorStateCopyWith<HairEditorState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HairEditorStateCopyWith<$Res> {
  factory $HairEditorStateCopyWith(
          HairEditorState value, $Res Function(HairEditorState) then) =
      _$HairEditorStateCopyWithImpl<$Res, HairEditorState>;
  @useResult
  $Res call(
      {List<String> thumbnailPathList,
      String? originalCameraImgPath,
      String? originalAssetImgPath});
}

/// @nodoc
class _$HairEditorStateCopyWithImpl<$Res, $Val extends HairEditorState>
    implements $HairEditorStateCopyWith<$Res> {
  _$HairEditorStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? thumbnailPathList = null,
    Object? originalCameraImgPath = freezed,
    Object? originalAssetImgPath = freezed,
  }) {
    return _then(_value.copyWith(
      thumbnailPathList: null == thumbnailPathList
          ? _value.thumbnailPathList
          : thumbnailPathList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      originalCameraImgPath: freezed == originalCameraImgPath
          ? _value.originalCameraImgPath
          : originalCameraImgPath // ignore: cast_nullable_to_non_nullable
              as String?,
      originalAssetImgPath: freezed == originalAssetImgPath
          ? _value.originalAssetImgPath
          : originalAssetImgPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HairEditorStateImplCopyWith<$Res>
    implements $HairEditorStateCopyWith<$Res> {
  factory _$$HairEditorStateImplCopyWith(_$HairEditorStateImpl value,
          $Res Function(_$HairEditorStateImpl) then) =
      __$$HairEditorStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<String> thumbnailPathList,
      String? originalCameraImgPath,
      String? originalAssetImgPath});
}

/// @nodoc
class __$$HairEditorStateImplCopyWithImpl<$Res>
    extends _$HairEditorStateCopyWithImpl<$Res, _$HairEditorStateImpl>
    implements _$$HairEditorStateImplCopyWith<$Res> {
  __$$HairEditorStateImplCopyWithImpl(
      _$HairEditorStateImpl _value, $Res Function(_$HairEditorStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? thumbnailPathList = null,
    Object? originalCameraImgPath = freezed,
    Object? originalAssetImgPath = freezed,
  }) {
    return _then(_$HairEditorStateImpl(
      thumbnailPathList: null == thumbnailPathList
          ? _value._thumbnailPathList
          : thumbnailPathList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      originalCameraImgPath: freezed == originalCameraImgPath
          ? _value.originalCameraImgPath
          : originalCameraImgPath // ignore: cast_nullable_to_non_nullable
              as String?,
      originalAssetImgPath: freezed == originalAssetImgPath
          ? _value.originalAssetImgPath
          : originalAssetImgPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$HairEditorStateImpl implements _HairEditorState {
  _$HairEditorStateImpl(
      {required final List<String> thumbnailPathList,
      this.originalCameraImgPath,
      this.originalAssetImgPath})
      : _thumbnailPathList = thumbnailPathList;

  final List<String> _thumbnailPathList;
  @override
  List<String> get thumbnailPathList {
    if (_thumbnailPathList is EqualUnmodifiableListView)
      return _thumbnailPathList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_thumbnailPathList);
  }

  @override
  final String? originalCameraImgPath;
  @override
  final String? originalAssetImgPath;

  @override
  String toString() {
    return 'HairEditorState(thumbnailPathList: $thumbnailPathList, originalCameraImgPath: $originalCameraImgPath, originalAssetImgPath: $originalAssetImgPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HairEditorStateImpl &&
            const DeepCollectionEquality()
                .equals(other._thumbnailPathList, _thumbnailPathList) &&
            (identical(other.originalCameraImgPath, originalCameraImgPath) ||
                other.originalCameraImgPath == originalCameraImgPath) &&
            (identical(other.originalAssetImgPath, originalAssetImgPath) ||
                other.originalAssetImgPath == originalAssetImgPath));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_thumbnailPathList),
      originalCameraImgPath,
      originalAssetImgPath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HairEditorStateImplCopyWith<_$HairEditorStateImpl> get copyWith =>
      __$$HairEditorStateImplCopyWithImpl<_$HairEditorStateImpl>(
          this, _$identity);
}

abstract class _HairEditorState implements HairEditorState {
  factory _HairEditorState(
      {required final List<String> thumbnailPathList,
      final String? originalCameraImgPath,
      final String? originalAssetImgPath}) = _$HairEditorStateImpl;

  @override
  List<String> get thumbnailPathList;
  @override
  String? get originalCameraImgPath;
  @override
  String? get originalAssetImgPath;
  @override
  @JsonKey(ignore: true)
  _$$HairEditorStateImplCopyWith<_$HairEditorStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
