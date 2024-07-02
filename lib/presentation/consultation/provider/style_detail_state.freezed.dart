// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'style_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$StyleDetailState {
  List<String> get salonImages => throw _privateConstructorUsedError;
  List<String> get designerImages => throw _privateConstructorUsedError;
  List<String> get customerImages => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $StyleDetailStateCopyWith<StyleDetailState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StyleDetailStateCopyWith<$Res> {
  factory $StyleDetailStateCopyWith(
          StyleDetailState value, $Res Function(StyleDetailState) then) =
      _$StyleDetailStateCopyWithImpl<$Res, StyleDetailState>;
  @useResult
  $Res call(
      {List<String> salonImages,
      List<String> designerImages,
      List<String> customerImages});
}

/// @nodoc
class _$StyleDetailStateCopyWithImpl<$Res, $Val extends StyleDetailState>
    implements $StyleDetailStateCopyWith<$Res> {
  _$StyleDetailStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? salonImages = null,
    Object? designerImages = null,
    Object? customerImages = null,
  }) {
    return _then(_value.copyWith(
      salonImages: null == salonImages
          ? _value.salonImages
          : salonImages // ignore: cast_nullable_to_non_nullable
              as List<String>,
      designerImages: null == designerImages
          ? _value.designerImages
          : designerImages // ignore: cast_nullable_to_non_nullable
              as List<String>,
      customerImages: null == customerImages
          ? _value.customerImages
          : customerImages // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StyleDetailStateImplCopyWith<$Res>
    implements $StyleDetailStateCopyWith<$Res> {
  factory _$$StyleDetailStateImplCopyWith(_$StyleDetailStateImpl value,
          $Res Function(_$StyleDetailStateImpl) then) =
      __$$StyleDetailStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<String> salonImages,
      List<String> designerImages,
      List<String> customerImages});
}

/// @nodoc
class __$$StyleDetailStateImplCopyWithImpl<$Res>
    extends _$StyleDetailStateCopyWithImpl<$Res, _$StyleDetailStateImpl>
    implements _$$StyleDetailStateImplCopyWith<$Res> {
  __$$StyleDetailStateImplCopyWithImpl(_$StyleDetailStateImpl _value,
      $Res Function(_$StyleDetailStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? salonImages = null,
    Object? designerImages = null,
    Object? customerImages = null,
  }) {
    return _then(_$StyleDetailStateImpl(
      salonImages: null == salonImages
          ? _value._salonImages
          : salonImages // ignore: cast_nullable_to_non_nullable
              as List<String>,
      designerImages: null == designerImages
          ? _value._designerImages
          : designerImages // ignore: cast_nullable_to_non_nullable
              as List<String>,
      customerImages: null == customerImages
          ? _value._customerImages
          : customerImages // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$StyleDetailStateImpl implements _StyleDetailState {
  _$StyleDetailStateImpl(
      {required final List<String> salonImages,
      required final List<String> designerImages,
      required final List<String> customerImages})
      : _salonImages = salonImages,
        _designerImages = designerImages,
        _customerImages = customerImages;

  final List<String> _salonImages;
  @override
  List<String> get salonImages {
    if (_salonImages is EqualUnmodifiableListView) return _salonImages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_salonImages);
  }

  final List<String> _designerImages;
  @override
  List<String> get designerImages {
    if (_designerImages is EqualUnmodifiableListView) return _designerImages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_designerImages);
  }

  final List<String> _customerImages;
  @override
  List<String> get customerImages {
    if (_customerImages is EqualUnmodifiableListView) return _customerImages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_customerImages);
  }

  @override
  String toString() {
    return 'StyleDetailState(salonImages: $salonImages, designerImages: $designerImages, customerImages: $customerImages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StyleDetailStateImpl &&
            const DeepCollectionEquality()
                .equals(other._salonImages, _salonImages) &&
            const DeepCollectionEquality()
                .equals(other._designerImages, _designerImages) &&
            const DeepCollectionEquality()
                .equals(other._customerImages, _customerImages));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_salonImages),
      const DeepCollectionEquality().hash(_designerImages),
      const DeepCollectionEquality().hash(_customerImages));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StyleDetailStateImplCopyWith<_$StyleDetailStateImpl> get copyWith =>
      __$$StyleDetailStateImplCopyWithImpl<_$StyleDetailStateImpl>(
          this, _$identity);
}

abstract class _StyleDetailState implements StyleDetailState {
  factory _StyleDetailState(
      {required final List<String> salonImages,
      required final List<String> designerImages,
      required final List<String> customerImages}) = _$StyleDetailStateImpl;

  @override
  List<String> get salonImages;
  @override
  List<String> get designerImages;
  @override
  List<String> get customerImages;
  @override
  @JsonKey(ignore: true)
  _$$StyleDetailStateImplCopyWith<_$StyleDetailStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
