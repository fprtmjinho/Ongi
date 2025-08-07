// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscribe_push_token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscribePushToken _$SubscribePushTokenFromJson(Map<String, dynamic> json) =>
    SubscribePushToken(
      registrationToken: json['registrationToken'] as String,
      userId: (json['userId'] as num).toInt(),
    );

Map<String, dynamic> _$SubscribePushTokenToJson(SubscribePushToken instance) =>
    <String, dynamic>{
      'registrationToken': instance.registrationToken,
      'userId': instance.userId,
    };
