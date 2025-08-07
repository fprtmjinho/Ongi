// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_subscribe_token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSubscribeToken _$GetSubscribeTokenFromJson(Map<String, dynamic> json) =>
    GetSubscribeToken(
      body: json['body'] as String,
      title: json['title'] as String,
      userId: (json['userId'] as num).toInt(),
    );

Map<String, dynamic> _$GetSubscribeTokenToJson(GetSubscribeToken instance) =>
    <String, dynamic>{
      'body': instance.body,
      'title': instance.title,
      'userId': instance.userId,
    };
