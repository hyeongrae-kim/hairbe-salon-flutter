// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorState _$ErrorStateFromJson(Map<String, dynamic> json) => ErrorState(
      code: json['code'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ErrorStateToJson(ErrorState instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
    };
