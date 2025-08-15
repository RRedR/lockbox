// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vault_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VaultItem _$VaultItemFromJson(Map<String, dynamic> json) => VaultItem(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
    )..description = json['description'] as String?;

Map<String, dynamic> _$VaultItemToJson(VaultItem instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'description': instance.description,
    };

Account _$AccountFromJson(Map<String, dynamic> json) => Account(
      username: json['username'] as String,
      password: json['password'] as String,
      url: json['url'] as String,
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String? ?? VaultItem.typeAccount,
    )..description = json['description'] as String?;

Map<String, dynamic> _$AccountToJson(Account instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'description': instance.description,
      'username': instance.username,
      'password': instance.password,
      'url': instance.url,
    };

Note _$NoteFromJson(Map<String, dynamic> json) => Note(
      content: json['content'] as String,
      name: json['name'] as String,
      id: json['id'] as String,
      type: json['type'] as String? ?? VaultItem.typeNote,
    )..description = json['description'] as String?;

Map<String, dynamic> _$NoteToJson(Note instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'description': instance.description,
      'content': instance.content,
    };
