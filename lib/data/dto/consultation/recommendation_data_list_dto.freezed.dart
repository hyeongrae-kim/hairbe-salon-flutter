// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recommendation_data_list_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecommendationDataListDto _$RecommendationDataListDtoFromJson(
    Map<String, dynamic> json) {
  return _RecommendationDataListDto.fromJson(json);
}

/// @nodoc
mixin _$RecommendationDataListDto {
  List<RecommendationDataDto> get recommendationDataList =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RecommendationDataListDtoCopyWith<RecommendationDataListDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecommendationDataListDtoCopyWith<$Res> {
  factory $RecommendationDataListDtoCopyWith(RecommendationDataListDto value,
          $Res Function(RecommendationDataListDto) then) =
      _$RecommendationDataListDtoCopyWithImpl<$Res, RecommendationDataListDto>;
  @useResult
  $Res call({List<RecommendationDataDto> recommendationDataList});
}

/// @nodoc
class _$RecommendationDataListDtoCopyWithImpl<$Res,
        $Val extends RecommendationDataListDto>
    implements $RecommendationDataListDtoCopyWith<$Res> {
  _$RecommendationDataListDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? recommendationDataList = null,
  }) {
    return _then(_value.copyWith(
      recommendationDataList: null == recommendationDataList
          ? _value.recommendationDataList
          : recommendationDataList // ignore: cast_nullable_to_non_nullable
              as List<RecommendationDataDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecommendationDataListDtoImplCopyWith<$Res>
    implements $RecommendationDataListDtoCopyWith<$Res> {
  factory _$$RecommendationDataListDtoImplCopyWith(
          _$RecommendationDataListDtoImpl value,
          $Res Function(_$RecommendationDataListDtoImpl) then) =
      __$$RecommendationDataListDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<RecommendationDataDto> recommendationDataList});
}

/// @nodoc
class __$$RecommendationDataListDtoImplCopyWithImpl<$Res>
    extends _$RecommendationDataListDtoCopyWithImpl<$Res,
        _$RecommendationDataListDtoImpl>
    implements _$$RecommendationDataListDtoImplCopyWith<$Res> {
  __$$RecommendationDataListDtoImplCopyWithImpl(
      _$RecommendationDataListDtoImpl _value,
      $Res Function(_$RecommendationDataListDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? recommendationDataList = null,
  }) {
    return _then(_$RecommendationDataListDtoImpl(
      recommendationDataList: null == recommendationDataList
          ? _value._recommendationDataList
          : recommendationDataList // ignore: cast_nullable_to_non_nullable
              as List<RecommendationDataDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecommendationDataListDtoImpl implements _RecommendationDataListDto {
  _$RecommendationDataListDtoImpl(
      {required final List<RecommendationDataDto> recommendationDataList})
      : _recommendationDataList = recommendationDataList;

  factory _$RecommendationDataListDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecommendationDataListDtoImplFromJson(json);

  final List<RecommendationDataDto> _recommendationDataList;
  @override
  List<RecommendationDataDto> get recommendationDataList {
    if (_recommendationDataList is EqualUnmodifiableListView)
      return _recommendationDataList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recommendationDataList);
  }

  @override
  String toString() {
    return 'RecommendationDataListDto(recommendationDataList: $recommendationDataList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecommendationDataListDtoImpl &&
            const DeepCollectionEquality().equals(
                other._recommendationDataList, _recommendationDataList));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_recommendationDataList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecommendationDataListDtoImplCopyWith<_$RecommendationDataListDtoImpl>
      get copyWith => __$$RecommendationDataListDtoImplCopyWithImpl<
          _$RecommendationDataListDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecommendationDataListDtoImplToJson(
      this,
    );
  }
}

abstract class _RecommendationDataListDto implements RecommendationDataListDto {
  factory _RecommendationDataListDto(
          {required final List<RecommendationDataDto> recommendationDataList}) =
      _$RecommendationDataListDtoImpl;

  factory _RecommendationDataListDto.fromJson(Map<String, dynamic> json) =
      _$RecommendationDataListDtoImpl.fromJson;

  @override
  List<RecommendationDataDto> get recommendationDataList;
  @override
  @JsonKey(ignore: true)
  _$$RecommendationDataListDtoImplCopyWith<_$RecommendationDataListDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
