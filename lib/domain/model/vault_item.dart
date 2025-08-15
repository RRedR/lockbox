import 'package:json_annotation/json_annotation.dart';

part 'vault_item.g.dart';

@JsonSerializable()
class VaultItem {
  VaultItem({required this.id, required this.name, required this.type});

  final String id;
  final String name;
  final String type;
  String? description;

  factory VaultItem.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case typeAccount:
        return Account.fromJson(json);
      case typeNote:
        return Note.fromJson(json);
      default:
        throw Exception('Unknown VaultItem type: ${json['type']}');
    }
  }

  Map<String, dynamic> toJson() {
    switch (type) {
      case typeAccount:
        return (this as Account).toJson();
      case typeNote:
        return (this as Note).toJson();
      default:
        throw Exception('Unknown VaultItem type: $type');
    }
  }

  static const String typeAccount = 'account';
  static const String typeNote = 'note';
  static const String typeUnknown = 'unknown';
}

@JsonSerializable()
class Account extends VaultItem {
  Account({
    required this.username,
    required this.password,
    required this.url,
    required super.id,
    required super.name,
    super.type = VaultItem.typeAccount,
  }) {
    description = username.isEmpty ? type.toUpperCase() : username;
  }

  final String username;
  final String password;
  final String url;

  factory Account.fromJson(Map<String, dynamic> json) =>
      _$AccountFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AccountToJson(this);
}

@JsonSerializable()
class Note extends VaultItem {
  Note({
    required this.content,
    required super.name,
    required super.id,
    super.type = VaultItem.typeNote,
  }) {
    description = content.isEmpty ? type.toUpperCase() : content;
  }

  final String content;

  factory Note.fromJson(Map<String, dynamic> json) => _$NoteFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$NoteToJson(this);
}
