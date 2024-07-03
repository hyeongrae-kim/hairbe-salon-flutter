// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_selection_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CustomerSelectionState {
  List<HairStyle> get styleImages => throw _privateConstructorUsedError;
  Uint8List? get userPhoto => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CustomerSelectionStateCopyWith<CustomerSelectionState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerSelectionStateCopyWith<$Res> {
  factory $CustomerSelectionStateCopyWith(CustomerSelectionState value,
          $Res Function(CustomerSelectionState) then) =
      _$CustomerSelectionStateCopyWithImpl<$Res, CustomerSelectionState>;
  @useResult
  $Res call({List<HairStyle> styleImages, Uint8List? userPhoto});
}

/// @nodoc
class _$CustomerSelectionStateCopyWithImpl<$Res,
        $Val extends CustomerSelectionState>
    implements $CustomerSelectionStateCopyWith<$Res> {
  _$CustomerSelectionStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleImages = null,
    Object? userPhoto = freezed,
  }) {
    return _then(_value.copyWith(
      styleImages: null == styleImages
          ? _value.styleImages
          : styleImages // ignore: cast_nullable_to_non_nullable
              as List<HairStyle>,
      userPhoto: freezed == userPhoto
          ? _value.userPhoto
          : userPhoto // ignore: cast_nullable_to_non_nullable
              as Uint8List?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CustomerSelectionStateImplCopyWith<$Res>
    implements $CustomerSelectionStateCopyWith<$Res> {
  factory _$$CustomerSelectionStateImplCopyWith(
          _$CustomerSelectionStateImpl value,
          $Res Function(_$CustomerSelectionStateImpl) then) =
      __$$CustomerSelectionStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<HairStyle> styleImages, Uint8List? userPhoto});
}

/// @nodoc
class __$$CustomerSelectionStateImplCopyWithImpl<$Res>
    extends _$CustomerSelectionStateCopyWithImpl<$Res,
        _$CustomerSelectionStateImpl>
    implements _$$CustomerSelectionStateImplCopyWith<$Res> {
  __$$CustomerSelectionStateImplCopyWithImpl(
      _$CustomerSelectionStateImpl _value,
      $Res Function(_$CustomerSelectionStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? styleImages = null,
    Object? userPhoto = freezed,
  }) {
    return _then(_$CustomerSelectionStateImpl(
      styleImages: null == styleImages
          ? _value._styleImages
          : styleImages // ignore: cast_nullable_to_non_nullable
              as List<HairStyle>,
      userPhoto: freezed == userPhoto
          ? _value.userPhoto
          : userPhoto // ignore: cast_nullable_to_non_nullable
              as Uint8List?,
    ));
  }
}

/// @nodoc

class _$CustomerSelectionStateImpl implements _CustomerSelectionState {
  _$CustomerSelectionStateImpl(
      {required final List<HairStyle> styleImages, required this.userPhoto})
      : _styleImages = styleImages;

  final List<HairStyle> _styleImages;
  @override
  List<HairStyle> get styleImages {
    if (_styleImages is EqualUnmodifiableListView) return _styleImages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_styleImages);
  }

  @override
  final Uint8List? userPhoto;

  @override
  String toString() {
    return 'CustomerSelectionState(styleImages: $styleImages, userPhoto: $userPhoto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerSelectionStateImpl &&
            const DeepCollectionEquality()
                .equals(other._styleImages, _styleImages) &&
            const DeepCollectionEquality().equals(other.userPhoto, userPhoto));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_styleImages),
      const DeepCollectionEquality().hash(userPhoto));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerSelectionStateImplCopyWith<_$CustomerSelectionStateImpl>
      get copyWith => __$$CustomerSelectionStateImplCopyWithImpl<
          _$CustomerSelectionStateImpl>(this, _$identity);
}

abstract class _CustomerSelectionState implements CustomerSelectionState {
  factory _CustomerSelectionState(
      {required final List<HairStyle> styleImages,
      required final Uint8List? userPhoto}) = _$CustomerSelectionStateImpl;

  @override
  List<HairStyle> get styleImages;
  @override
  Uint8List? get userPhoto;
  @override
  @JsonKey(ignore: true)
  _$$CustomerSelectionStateImplCopyWith<_$CustomerSelectionStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
