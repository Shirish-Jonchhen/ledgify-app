// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) =>
    _AuthResponse(
      success: json['success'] as bool,
      profileSetup: json['profile_setup'] as bool,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String,
    );

Map<String, dynamic> _$AuthResponseToJson(_AuthResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'profile_setup': instance.profileSetup,
      'user': instance.user,
      'token': instance.token,
    };

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: json['id'] as String,
  name: json['name'] as String,
  phoneNumber: json['phone_number'] as String,
  avatar: json['avatar'] as String?,
  deviceInfo: json['device_info'] as String?,
  verifiedAt: json['verified_at'] as String?,
  organizations: (json['organizations'] as List<dynamic>)
      .map((e) => Organization.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'phone_number': instance.phoneNumber,
  'avatar': instance.avatar,
  'device_info': instance.deviceInfo,
  'verified_at': instance.verifiedAt,
  'organizations': instance.organizations,
};

_Organization _$OrganizationFromJson(Map<String, dynamic> json) =>
    _Organization(
      id: json['id'] as String,
      ownerId: json['owner_id'] as String,
      name: json['name'] as String,
      contact: json['contact'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$OrganizationToJson(_Organization instance) =>
    <String, dynamic>{
      'id': instance.id,
      'owner_id': instance.ownerId,
      'name': instance.name,
      'contact': instance.contact,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
