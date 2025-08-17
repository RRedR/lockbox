// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vault_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VaultItemEntity _$VaultItemEntityFromJson(Map<String, dynamic> json) =>
    VaultItemEntity(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      notes: json['notes'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$VaultItemEntityToJson(VaultItemEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'notes': instance.notes,
      'description': instance.description,
    };

AccountEntity _$AccountEntityFromJson(Map<String, dynamic> json) =>
    AccountEntity(
      username: json['username'] as String,
      password: json['password'] as String,
      url: json['url'] as String,
      id: json['id'] as String,
      name: json['name'] as String,
      notes: json['notes'] as String,
      description: json['description'] as String,
      type: json['type'] as String? ?? VaultItem.typeAccount,
    );

Map<String, dynamic> _$AccountEntityToJson(AccountEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'notes': instance.notes,
      'description': instance.description,
      'username': instance.username,
      'password': instance.password,
      'url': instance.url,
    };

NoteEntity _$NoteEntityFromJson(Map<String, dynamic> json) => NoteEntity(
      id: json['id'] as String,
      name: json['name'] as String,
      notes: json['notes'] as String,
      description: json['description'] as String,
      type: json['type'] as String? ?? VaultItem.typeNote,
    );

Map<String, dynamic> _$NoteEntityToJson(NoteEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'notes': instance.notes,
      'description': instance.description,
    };
