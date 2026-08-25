// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  fullName: json['fullName'] as String,
  email: json['email'] as String,
  balance: (json['balance'] as num).toInt(),
  accountNumber: json['accountNumber'] as String?,
);

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'email': instance.email,
      'balance': instance.balance,
      'accountNumber': instance.accountNumber,
    };
