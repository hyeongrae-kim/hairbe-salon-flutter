// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'styles_by_category.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StylesByCategory _$StylesByCategoryFromJson(Map<String, dynamic> json) {
  return _StylesByCategory.fromJson(json);
}

/// @nodoc
mixin _$StylesByCategory {
  List<String> get categoryList => throw _privateConstructorUsedError;
  List<HairStyleDto> get styleList => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StylesByCategoryCopyWith<StylesByCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StylesByCategoryCopyWith<$Res> {
  factory $StylesByCategoryCopyWith(
          StylesByCategory value, $Res Function(StylesByCategory) then) =
      _$StylesByCategoryCopyWithImpl<$Res, StylesByCategory>;
  @useResult
  $Res call({List<String> categoryList, List<HairStyleDto> styleList});
}

/// @nodoc
class _$StylesByCategoryCopyWithImpl<$Res, $Val extends StylesByCategory>
    implements $StylesByCategoryCopyWith<$Res> {
  _$StylesByCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryList = null,
    Object? styleList = null,
  }) {
    return _then(_value.copyWith(
      categoryList: null == categoryList
          ? _value.categoryList
          : categoryList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      styleList: null == styleList
          ? _value.styleList
          : styleList // ignore: cast_nullable_to_non_nullable
              as List<HairStyleDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StylesByCategoryImplCopyWith<$Res>
    implements $StylesByCategoryCopyWith<$Res> {
  factory _$$StylesByCategoryImplCopyWith(_$StylesByCategoryImpl value,
          $Res Function(_$StylesByCategoryImpl) then) =
      __$$StylesByCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> categoryList, List<HairStyleDto> styleList});
}

/// @nodoc
class __$$StylesByCategoryImplCopyWithImpl<$Res>
    extends _$StylesByCategoryCopyWithImpl<$Res, _$StylesByCategoryImpl>
    implements _$$StylesByCategoryImplCopyWith<$Res> {
  __$$StylesByCategoryImplCopyWithImpl(_$StylesByCategoryImpl _value,
      $Res Function(_$StylesByCategoryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryList = null,
    Object? styleList = null,
  }) {
    return _then(_$StylesByCategoryImpl(
      categoryList: null == categoryList
          ? _value._categoryList
          : categoryList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      styleList: null == styleList
          ? _value._styleList
          : styleList // ignore: cast_nullable_to_non_nullable
              as List<HairStyleDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StylesByCategoryImpl implements _StylesByCategory {
  _$StylesByCategoryImpl(
      {required final List<String> categoryList,
      required final List<HairStyleDto> styleList})
      : _categoryList = categoryList,
        _styleList = styleList;

  factory _$StylesByCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$StylesByCategoryImplFromJson(json);

  final List<String> _categoryList;
  @override
  List<String> get categoryList {
    if (_categoryList is EqualUnmodifiableListView) return _categoryList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categoryList);
  }

  final List<HairStyleDto> _styleList;
  @override
  List<HairStyleDto> get styleList {
    if (_styleList is EqualUnmodifiableListView) return _styleList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_styleList);
  }

  @override
  String toString() {
    return 'StylesByCategory(categoryList: $categoryList, styleList: $styleList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StylesByCategoryImpl &&
            const DeepCollectionEquality()
                .equals(other._categoryList, _categoryList) &&
            const DeepCollectionEquality()
                .equals(other._styleList, _styleList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_categoryList),
      const DeepCollectionEquality().hash(_styleList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StylesByCategoryImplCopyWith<_$StylesByCategoryImpl> get copyWith =>
      __$$StylesByCategoryImplCopyWithImpl<_$StylesByCategoryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StylesByCategoryImplToJson(
      this,
    );
  }
}

abstract class _StylesByCategory implements StylesByCategory {
  factory _StylesByCategory(
      {required final List<String> categoryList,
      required final List<HairStyleDto> styleList}) = _$StylesByCategoryImpl;

  factory _StylesByCategory.fromJson(Map<String, dynamic> json) =
      _$StylesByCategoryImpl.fromJson;

  @override
  List<String> get categoryList;
  @override
  List<HairStyleDto> get styleList;
  @override
  @JsonKey(ignore: true)
  _$$StylesByCategoryImplCopyWith<_$StylesByCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
