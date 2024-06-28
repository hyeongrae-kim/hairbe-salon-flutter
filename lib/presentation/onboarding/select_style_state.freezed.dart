// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'select_style_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SelectStyleState {
  List<SelectStyleImage> get styleImages => throw _privateConstructorUsedError;
  List<SelectStyleImage> get selectedStyleImages =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $SelectStyleStateCopyWith<SelectStyleState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SelectStyleStateCopyWith<$Res> {
  factory $SelectStyleStateCopyWith(
          SelectStyleState value, $Res Function(SelectStyleState) then) =
      _$SelectStyleStateCopyWithImpl<$Res, SelectStyleState>;
  @useResult
  $Res call(
      {List<SelectStyleImage> styleImages,
      List<SelectStyleImage> selectedStyleImages});
}

/// @nodoc
class _$SelectStyleStateCopyWithImpl<$Res, $Val extends SelectStyleState>
    implements $SelectStyleStateCopyWith<$Res> {
  _$SelectStyleStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleImages = null,
    Object? selectedStyleImages = null,
  }) {
    return _then(_value.copyWith(
      styleImages: null == styleImages
          ? _value.styleImages
          : styleImages // ignore: cast_nullable_to_non_nullable
              as List<SelectStyleImage>,
      selectedStyleImages: null == selectedStyleImages
          ? _value.selectedStyleImages
          : selectedStyleImages // ignore: cast_nullable_to_non_nullable
              as List<SelectStyleImage>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SelectStyleStateImplCopyWith<$Res>
    implements $SelectStyleStateCopyWith<$Res> {
  factory _$$SelectStyleStateImplCopyWith(_$SelectStyleStateImpl value,
          $Res Function(_$SelectStyleStateImpl) then) =
      __$$SelectStyleStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<SelectStyleImage> styleImages,
      List<SelectStyleImage> selectedStyleImages});
}

/// @nodoc
class __$$SelectStyleStateImplCopyWithImpl<$Res>
    extends _$SelectStyleStateCopyWithImpl<$Res, _$SelectStyleStateImpl>
    implements _$$SelectStyleStateImplCopyWith<$Res> {
  __$$SelectStyleStateImplCopyWithImpl(_$SelectStyleStateImpl _value,
      $Res Function(_$SelectStyleStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleImages = null,
    Object? selectedStyleImages = null,
  }) {
    return _then(_$SelectStyleStateImpl(
      styleImages: null == styleImages
          ? _value._styleImages
          : styleImages // ignore: cast_nullable_to_non_nullable
              as List<SelectStyleImage>,
      selectedStyleImages: null == selectedStyleImages
          ? _value._selectedStyleImages
          : selectedStyleImages // ignore: cast_nullable_to_non_nullable
              as List<SelectStyleImage>,
    ));
  }
}

/// @nodoc

class _$SelectStyleStateImpl implements _SelectStyleState {
  _$SelectStyleStateImpl(
      {required final List<SelectStyleImage> styleImages,
      required final List<SelectStyleImage> selectedStyleImages})
      : _styleImages = styleImages,
        _selectedStyleImages = selectedStyleImages;

  final List<SelectStyleImage> _styleImages;
  @override
  List<SelectStyleImage> get styleImages {
    if (_styleImages is EqualUnmodifiableListView) return _styleImages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_styleImages);
  }

  final List<SelectStyleImage> _selectedStyleImages;
  @override
  List<SelectStyleImage> get selectedStyleImages {
    if (_selectedStyleImages is EqualUnmodifiableListView)
      return _selectedStyleImages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_selectedStyleImages);
  }

  @override
  String toString() {
    return 'SelectStyleState(styleImages: $styleImages, selectedStyleImages: $selectedStyleImages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectStyleStateImpl &&
            const DeepCollectionEquality()
                .equals(other._styleImages, _styleImages) &&
            const DeepCollectionEquality()
                .equals(other._selectedStyleImages, _selectedStyleImages));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_styleImages),
      const DeepCollectionEquality().hash(_selectedStyleImages));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectStyleStateImplCopyWith<_$SelectStyleStateImpl> get copyWith =>
      __$$SelectStyleStateImplCopyWithImpl<_$SelectStyleStateImpl>(
          this, _$identity);
}

abstract class _SelectStyleState implements SelectStyleState {
  factory _SelectStyleState(
          {required final List<SelectStyleImage> styleImages,
          required final List<SelectStyleImage> selectedStyleImages}) =
      _$SelectStyleStateImpl;

  @override
  List<SelectStyleImage> get styleImages;
  @override
  List<SelectStyleImage> get selectedStyleImages;
  @override
  @JsonKey(ignore: true)
  _$$SelectStyleStateImplCopyWith<_$SelectStyleStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
