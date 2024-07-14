// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'designer_info_list_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DesignerInfoListDto _$DesignerInfoListDtoFromJson(Map<String, dynamic> json) {
  return _DesignerInfoListDto.fromJson(json);
}

/// @nodoc
mixin _$DesignerInfoListDto {
  List<DesignerInfoDto> get designerInfos => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DesignerInfoListDtoCopyWith<DesignerInfoListDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DesignerInfoListDtoCopyWith<$Res> {
  factory $DesignerInfoListDtoCopyWith(
          DesignerInfoListDto value, $Res Function(DesignerInfoListDto) then) =
      _$DesignerInfoListDtoCopyWithImpl<$Res, DesignerInfoListDto>;
  @useResult
  $Res call({List<DesignerInfoDto> designerInfos});
}

/// @nodoc
class _$DesignerInfoListDtoCopyWithImpl<$Res, $Val extends DesignerInfoListDto>
    implements $DesignerInfoListDtoCopyWith<$Res> {
  _$DesignerInfoListDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? designerInfos = null,
  }) {
    return _then(_value.copyWith(
      designerInfos: null == designerInfos
          ? _value.designerInfos
          : designerInfos // ignore: cast_nullable_to_non_nullable
              as List<DesignerInfoDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DesignerInfoListDtoImplCopyWith<$Res>
    implements $DesignerInfoListDtoCopyWith<$Res> {
  factory _$$DesignerInfoListDtoImplCopyWith(_$DesignerInfoListDtoImpl value,
          $Res Function(_$DesignerInfoListDtoImpl) then) =
      __$$DesignerInfoListDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<DesignerInfoDto> designerInfos});
}

/// @nodoc
class __$$DesignerInfoListDtoImplCopyWithImpl<$Res>
    extends _$DesignerInfoListDtoCopyWithImpl<$Res, _$DesignerInfoListDtoImpl>
    implements _$$DesignerInfoListDtoImplCopyWith<$Res> {
  __$$DesignerInfoListDtoImplCopyWithImpl(_$DesignerInfoListDtoImpl _value,
      $Res Function(_$DesignerInfoListDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? designerInfos = null,
  }) {
    return _then(_$DesignerInfoListDtoImpl(
      designerInfos: null == designerInfos
          ? _value._designerInfos
          : designerInfos // ignore: cast_nullable_to_non_nullable
              as List<DesignerInfoDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DesignerInfoListDtoImpl implements _DesignerInfoListDto {
  _$DesignerInfoListDtoImpl(
      {required final List<DesignerInfoDto> designerInfos})
      : _designerInfos = designerInfos;

  factory _$DesignerInfoListDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DesignerInfoListDtoImplFromJson(json);

  final List<DesignerInfoDto> _designerInfos;
  @override
  List<DesignerInfoDto> get designerInfos {
    if (_designerInfos is EqualUnmodifiableListView) return _designerInfos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_designerInfos);
  }

  @override
  String toString() {
    return 'DesignerInfoListDto(designerInfos: $designerInfos)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DesignerInfoListDtoImpl &&
            const DeepCollectionEquality()
                .equals(other._designerInfos, _designerInfos));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_designerInfos));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DesignerInfoListDtoImplCopyWith<_$DesignerInfoListDtoImpl> get copyWith =>
      __$$DesignerInfoListDtoImplCopyWithImpl<_$DesignerInfoListDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DesignerInfoListDtoImplToJson(
      this,
    );
  }
}

abstract class _DesignerInfoListDto implements DesignerInfoListDto {
  factory _DesignerInfoListDto(
          {required final List<DesignerInfoDto> designerInfos}) =
      _$DesignerInfoListDtoImpl;

  factory _DesignerInfoListDto.fromJson(Map<String, dynamic> json) =
      _$DesignerInfoListDtoImpl.fromJson;

  @override
  List<DesignerInfoDto> get designerInfos;
  @override
  @JsonKey(ignore: true)
  _$$DesignerInfoListDtoImplCopyWith<_$DesignerInfoListDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
