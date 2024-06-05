// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'editor_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EditorState {
  List<String> get thumbnailPathList => throw _privateConstructorUsedError;
  List<String> get imgPathList => throw _privateConstructorUsedError;
  String get imgName => throw _privateConstructorUsedError;
  int get selectedIdx => throw _privateConstructorUsedError;
  bool get initState => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $EditorStateCopyWith<EditorState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditorStateCopyWith<$Res> {
  factory $EditorStateCopyWith(
          EditorState value, $Res Function(EditorState) then) =
      _$EditorStateCopyWithImpl<$Res, EditorState>;
  @useResult
  $Res call(
      {List<String> thumbnailPathList,
      List<String> imgPathList,
      String imgName,
      int selectedIdx,
      bool initState});
}

/// @nodoc
class _$EditorStateCopyWithImpl<$Res, $Val extends EditorState>
    implements $EditorStateCopyWith<$Res> {
  _$EditorStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? thumbnailPathList = null,
    Object? imgPathList = null,
    Object? imgName = null,
    Object? selectedIdx = null,
    Object? initState = null,
  }) {
    return _then(_value.copyWith(
      thumbnailPathList: null == thumbnailPathList
          ? _value.thumbnailPathList
          : thumbnailPathList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      imgPathList: null == imgPathList
          ? _value.imgPathList
          : imgPathList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      imgName: null == imgName
          ? _value.imgName
          : imgName // ignore: cast_nullable_to_non_nullable
              as String,
      selectedIdx: null == selectedIdx
          ? _value.selectedIdx
          : selectedIdx // ignore: cast_nullable_to_non_nullable
              as int,
      initState: null == initState
          ? _value.initState
          : initState // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EditorStateImplCopyWith<$Res>
    implements $EditorStateCopyWith<$Res> {
  factory _$$EditorStateImplCopyWith(
          _$EditorStateImpl value, $Res Function(_$EditorStateImpl) then) =
      __$$EditorStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<String> thumbnailPathList,
      List<String> imgPathList,
      String imgName,
      int selectedIdx,
      bool initState});
}

/// @nodoc
class __$$EditorStateImplCopyWithImpl<$Res>
    extends _$EditorStateCopyWithImpl<$Res, _$EditorStateImpl>
    implements _$$EditorStateImplCopyWith<$Res> {
  __$$EditorStateImplCopyWithImpl(
      _$EditorStateImpl _value, $Res Function(_$EditorStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? thumbnailPathList = null,
    Object? imgPathList = null,
    Object? imgName = null,
    Object? selectedIdx = null,
    Object? initState = null,
  }) {
    return _then(_$EditorStateImpl(
      thumbnailPathList: null == thumbnailPathList
          ? _value._thumbnailPathList
          : thumbnailPathList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      imgPathList: null == imgPathList
          ? _value._imgPathList
          : imgPathList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      imgName: null == imgName
          ? _value.imgName
          : imgName // ignore: cast_nullable_to_non_nullable
              as String,
      selectedIdx: null == selectedIdx
          ? _value.selectedIdx
          : selectedIdx // ignore: cast_nullable_to_non_nullable
              as int,
      initState: null == initState
          ? _value.initState
          : initState // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$EditorStateImpl implements _EditorState {
  _$EditorStateImpl(
      {required final List<String> thumbnailPathList,
      required final List<String> imgPathList,
      required this.imgName,
      required this.selectedIdx,
      required this.initState})
      : _thumbnailPathList = thumbnailPathList,
        _imgPathList = imgPathList;

  final List<String> _thumbnailPathList;
  @override
  List<String> get thumbnailPathList {
    if (_thumbnailPathList is EqualUnmodifiableListView)
      return _thumbnailPathList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_thumbnailPathList);
  }

  final List<String> _imgPathList;
  @override
  List<String> get imgPathList {
    if (_imgPathList is EqualUnmodifiableListView) return _imgPathList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_imgPathList);
  }

  @override
  final String imgName;
  @override
  final int selectedIdx;
  @override
  final bool initState;

  @override
  String toString() {
    return 'EditorState(thumbnailPathList: $thumbnailPathList, imgPathList: $imgPathList, imgName: $imgName, selectedIdx: $selectedIdx, initState: $initState)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditorStateImpl &&
            const DeepCollectionEquality()
                .equals(other._thumbnailPathList, _thumbnailPathList) &&
            const DeepCollectionEquality()
                .equals(other._imgPathList, _imgPathList) &&
            (identical(other.imgName, imgName) || other.imgName == imgName) &&
            (identical(other.selectedIdx, selectedIdx) ||
                other.selectedIdx == selectedIdx) &&
            (identical(other.initState, initState) ||
                other.initState == initState));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_thumbnailPathList),
      const DeepCollectionEquality().hash(_imgPathList),
      imgName,
      selectedIdx,
      initState);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EditorStateImplCopyWith<_$EditorStateImpl> get copyWith =>
      __$$EditorStateImplCopyWithImpl<_$EditorStateImpl>(this, _$identity);
}

abstract class _EditorState implements EditorState {
  factory _EditorState(
      {required final List<String> thumbnailPathList,
      required final List<String> imgPathList,
      required final String imgName,
      required final int selectedIdx,
      required final bool initState}) = _$EditorStateImpl;

  @override
  List<String> get thumbnailPathList;
  @override
  List<String> get imgPathList;
  @override
  String get imgName;
  @override
  int get selectedIdx;
  @override
  bool get initState;
  @override
  @JsonKey(ignore: true)
  _$$EditorStateImplCopyWith<_$EditorStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
