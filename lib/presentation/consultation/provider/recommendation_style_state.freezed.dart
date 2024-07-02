// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recommendation_style_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RecommendationStyleState {
  List<HairStyle> get recommendationStyles =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $RecommendationStyleStateCopyWith<RecommendationStyleState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecommendationStyleStateCopyWith<$Res> {
  factory $RecommendationStyleStateCopyWith(RecommendationStyleState value,
          $Res Function(RecommendationStyleState) then) =
      _$RecommendationStyleStateCopyWithImpl<$Res, RecommendationStyleState>;
  @useResult
  $Res call({List<HairStyle> recommendationStyles});
}

/// @nodoc
class _$RecommendationStyleStateCopyWithImpl<$Res,
        $Val extends RecommendationStyleState>
    implements $RecommendationStyleStateCopyWith<$Res> {
  _$RecommendationStyleStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? recommendationStyles = null,
  }) {
    return _then(_value.copyWith(
      recommendationStyles: null == recommendationStyles
          ? _value.recommendationStyles
          : recommendationStyles // ignore: cast_nullable_to_non_nullable
              as List<HairStyle>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecommendationStyleStateImplCopyWith<$Res>
    implements $RecommendationStyleStateCopyWith<$Res> {
  factory _$$RecommendationStyleStateImplCopyWith(
          _$RecommendationStyleStateImpl value,
          $Res Function(_$RecommendationStyleStateImpl) then) =
      __$$RecommendationStyleStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<HairStyle> recommendationStyles});
}

/// @nodoc
class __$$RecommendationStyleStateImplCopyWithImpl<$Res>
    extends _$RecommendationStyleStateCopyWithImpl<$Res,
        _$RecommendationStyleStateImpl>
    implements _$$RecommendationStyleStateImplCopyWith<$Res> {
  __$$RecommendationStyleStateImplCopyWithImpl(
      _$RecommendationStyleStateImpl _value,
      $Res Function(_$RecommendationStyleStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? recommendationStyles = null,
  }) {
    return _then(_$RecommendationStyleStateImpl(
      recommendationStyles: null == recommendationStyles
          ? _value._recommendationStyles
          : recommendationStyles // ignore: cast_nullable_to_non_nullable
              as List<HairStyle>,
    ));
  }
}

/// @nodoc

class _$RecommendationStyleStateImpl implements _RecommendationStyleState {
  _$RecommendationStyleStateImpl(
      {required final List<HairStyle> recommendationStyles})
      : _recommendationStyles = recommendationStyles;

  final List<HairStyle> _recommendationStyles;
  @override
  List<HairStyle> get recommendationStyles {
    if (_recommendationStyles is EqualUnmodifiableListView)
      return _recommendationStyles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recommendationStyles);
  }

  @override
  String toString() {
    return 'RecommendationStyleState(recommendationStyles: $recommendationStyles)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecommendationStyleStateImpl &&
            const DeepCollectionEquality()
                .equals(other._recommendationStyles, _recommendationStyles));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_recommendationStyles));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecommendationStyleStateImplCopyWith<_$RecommendationStyleStateImpl>
      get copyWith => __$$RecommendationStyleStateImplCopyWithImpl<
          _$RecommendationStyleStateImpl>(this, _$identity);
}

abstract class _RecommendationStyleState implements RecommendationStyleState {
  factory _RecommendationStyleState(
          {required final List<HairStyle> recommendationStyles}) =
      _$RecommendationStyleStateImpl;

  @override
  List<HairStyle> get recommendationStyles;
  @override
  @JsonKey(ignore: true)
  _$$RecommendationStyleStateImplCopyWith<_$RecommendationStyleStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
