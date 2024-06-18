// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'style_select_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StyleSelectState {
  List<List<StylePhotoModel>> get photoList =>
      throw _privateConstructorUsedError;
  List<Point<num>> get selectedList => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $StyleSelectStateCopyWith<StyleSelectState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StyleSelectStateCopyWith<$Res> {
  factory $StyleSelectStateCopyWith(
          StyleSelectState value, $Res Function(StyleSelectState) then) =
      _$StyleSelectStateCopyWithImpl<$Res, StyleSelectState>;
  @useResult
  $Res call(
      {List<List<StylePhotoModel>> photoList, List<Point<num>> selectedList});
}

/// @nodoc
class _$StyleSelectStateCopyWithImpl<$Res, $Val extends StyleSelectState>
    implements $StyleSelectStateCopyWith<$Res> {
  _$StyleSelectStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? photoList = null,
    Object? selectedList = null,
  }) {
    return _then(_value.copyWith(
      photoList: null == photoList
          ? _value.photoList
          : photoList // ignore: cast_nullable_to_non_nullable
              as List<List<StylePhotoModel>>,
      selectedList: null == selectedList
          ? _value.selectedList
          : selectedList // ignore: cast_nullable_to_non_nullable
              as List<Point<num>>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StyleSelectStateImplCopyWith<$Res>
    implements $StyleSelectStateCopyWith<$Res> {
  factory _$$StyleSelectStateImplCopyWith(_$StyleSelectStateImpl value,
          $Res Function(_$StyleSelectStateImpl) then) =
      __$$StyleSelectStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<List<StylePhotoModel>> photoList, List<Point<num>> selectedList});
}

/// @nodoc
class __$$StyleSelectStateImplCopyWithImpl<$Res>
    extends _$StyleSelectStateCopyWithImpl<$Res, _$StyleSelectStateImpl>
    implements _$$StyleSelectStateImplCopyWith<$Res> {
  __$$StyleSelectStateImplCopyWithImpl(_$StyleSelectStateImpl _value,
      $Res Function(_$StyleSelectStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? photoList = null,
    Object? selectedList = null,
  }) {
    return _then(_$StyleSelectStateImpl(
      photoList: null == photoList
          ? _value._photoList
          : photoList // ignore: cast_nullable_to_non_nullable
              as List<List<StylePhotoModel>>,
      selectedList: null == selectedList
          ? _value._selectedList
          : selectedList // ignore: cast_nullable_to_non_nullable
              as List<Point<num>>,
    ));
  }
}

/// @nodoc

class _$StyleSelectStateImpl implements _StyleSelectState {
  _$StyleSelectStateImpl(
      {required final List<List<StylePhotoModel>> photoList,
      required final List<Point<num>> selectedList})
      : _photoList = photoList,
        _selectedList = selectedList;

  final List<List<StylePhotoModel>> _photoList;
  @override
  List<List<StylePhotoModel>> get photoList {
    if (_photoList is EqualUnmodifiableListView) return _photoList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_photoList);
  }

  final List<Point<num>> _selectedList;
  @override
  List<Point<num>> get selectedList {
    if (_selectedList is EqualUnmodifiableListView) return _selectedList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_selectedList);
  }

  @override
  String toString() {
    return 'StyleSelectState(photoList: $photoList, selectedList: $selectedList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StyleSelectStateImpl &&
            const DeepCollectionEquality()
                .equals(other._photoList, _photoList) &&
            const DeepCollectionEquality()
                .equals(other._selectedList, _selectedList));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_photoList),
      const DeepCollectionEquality().hash(_selectedList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StyleSelectStateImplCopyWith<_$StyleSelectStateImpl> get copyWith =>
      __$$StyleSelectStateImplCopyWithImpl<_$StyleSelectStateImpl>(
          this, _$identity);
}

abstract class _StyleSelectState implements StyleSelectState {
  factory _StyleSelectState(
      {required final List<List<StylePhotoModel>> photoList,
      required final List<Point<num>> selectedList}) = _$StyleSelectStateImpl;

  @override
  List<List<StylePhotoModel>> get photoList;
  @override
  List<Point<num>> get selectedList;
  @override
  @JsonKey(ignore: true)
  _$$StyleSelectStateImplCopyWith<_$StyleSelectStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
