import 'package:json_annotation/json_annotation.dart';
import 'package:lockbox/domain/model/vault_item.dart';

part 'vault_item_entity.g.dart';

@JsonSerializable()
class VaultItemEntity {
  const VaultItemEntity({
    required this.id,
    required this.name,
    required this.type,
    required this.notes,
    required this.description,
  });

  final String id;
  final String name;
  final String type;
  final String notes;
  final String description;

  factory VaultItemEntity.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case VaultItem.typeAccount:
        return AccountEntity.fromJson(json);
      case VaultItem.typeNote:
        return NoteEntity.fromJson(json);
      default:
        throw Exception('Unknown VaultItem type: ${json['type']}');
    }
  }

  factory VaultItemEntity.fromVaultItem(VaultItem item) {
    switch (item.type) {
      case VaultItem.typeAccount:
        return AccountEntity.fromAccount(item as Account);
      case VaultItem.typeNote:
        return NoteEntity.fromNote(item as Note);
      default:
        throw Exception('Unknown VaultItem type: ${item.type}');
    }
  }

  Map<String, dynamic> toJson() {
    switch (type) {
      case VaultItem.typeAccount:
        return (this as AccountEntity).toJson();
      case VaultItem.typeNote:
        return (this as NoteEntity).toJson();
      default:
        throw Exception('Unknown VaultItem type: $type');
    }
  }

  VaultItem toVaultItem() {
    switch (type) {
      case VaultItem.typeAccount:
        return (this as AccountEntity).toAccount();
      case VaultItem.typeNote:
        return (this as NoteEntity).toNote();
      default:
        throw Exception('Unknown VaultItem type: $type');
    }
  }
}

@JsonSerializable()
class AccountEntity extends VaultItemEntity {
  const AccountEntity({
    required this.username,
    required this.password,
    required this.url,
    required super.id,
    required super.name,
    required super.notes,
    required super.description,
    super.type = VaultItem.typeAccount,
  });

  final String username;
  final String password;
  final String url;

  factory AccountEntity.fromJson(Map<String, dynamic> json) =>
      _$AccountEntityFromJson(json);

  factory AccountEntity.fromAccount(Account account) {
    return AccountEntity(
      id: account.id,
      name: account.name,
      type: account.type,
      notes: account.notes,
      description: account.description,
      username: account.username,
      password: account.password,
      url: account.url,
    );
  }

  @override
  Map<String, dynamic> toJson() => _$AccountEntityToJson(this);

  Account toAccount() {
    return Account(
      id: id,
      name: name,
      type: type,
      notes: notes,
      description: description,
      username: username,
      password: password,
      url: url,
    );
  }
}

@JsonSerializable()
class NoteEntity extends VaultItemEntity {
  const NoteEntity({
    required super.id,
    required super.name,
    required super.notes,
    required super.description,
    super.type = VaultItem.typeNote,
  });

  factory NoteEntity.fromJson(Map<String, dynamic> json) =>
      _$NoteEntityFromJson(json);

  factory NoteEntity.fromNote(Note note) {
    return NoteEntity(
      id: note.id,
      name: note.name,
      type: note.type,
      notes: note.notes,
      description: note.description,
    );
  }

  @override
  Map<String, dynamic> toJson() => _$NoteEntityToJson(this);

  Note toNote() {
    return Note(
      id: id,
      name: name,
      type: type,
      notes: notes,
      description: description,
    );
  }
}
