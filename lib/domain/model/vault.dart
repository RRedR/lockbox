import 'package:json_annotation/json_annotation.dart';
import 'package:lockbox/domain/model/vault_item.dart';

part 'vault.g.dart';

@JsonSerializable()
class Vault {
  const Vault({required this.id, required this.items});

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'items')
  final List<VaultItem> items;

  factory Vault.fromJson(Map<String, dynamic> json) => _$VaultFromJson(json);

  Map<String, dynamic> toJson() => _$VaultToJson(this);
}
