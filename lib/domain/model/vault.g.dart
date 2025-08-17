// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vault.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Vault _$VaultFromJson(Map<String, dynamic> json) => Vault(
      id: json['id'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => VaultItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$VaultToJson(Vault instance) => <String, dynamic>{
      'id': instance.id,
      'items': instance.items,
    };
