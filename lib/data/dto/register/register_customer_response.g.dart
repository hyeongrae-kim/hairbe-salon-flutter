// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_customer_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RegisterCustomerResponseImpl _$$RegisterCustomerResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$RegisterCustomerResponseImpl(
      customerId: json['customerId'] as int,
      message: json['message'] as String,
      eta: json['eta'] as int,
    );

Map<String, dynamic> _$$RegisterCustomerResponseImplToJson(
        _$RegisterCustomerResponseImpl instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'message': instance.message,
      'eta': instance.eta,
    };
