import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:lockbox/data/model/vault_item_entity.dart';
import 'package:lockbox/domain/model/vault_item.dart';

part 'vault.g.dart';

@JsonSerializable()
class Vault extends Equatable {
  const Vault({required this.id, required this.items});

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'items')
  final List<VaultItemEntity> items;

  factory Vault.fromJson(Map<String, dynamic> json) => _$VaultFromJson(json);

  Map<String, dynamic> toJson() => _$VaultToJson(this);

  @override
  List<Object?> get props => [id, items];
}
