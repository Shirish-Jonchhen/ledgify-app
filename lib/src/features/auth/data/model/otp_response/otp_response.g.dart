// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OtpResponse _$OtpResponseFromJson(Map<String, dynamic> json) => _OtpResponse(
  verificationId: json['verificationId'] as String,
  resendToken: (json['resendToken'] as num?)?.toInt(),
);

Map<String, dynamic> _$OtpResponseToJson(_OtpResponse instance) =>
    <String, dynamic>{
      'verificationId': instance.verificationId,
      'resendToken': instance.resendToken,
    };
