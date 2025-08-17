import 'package:equatable/equatable.dart';

abstract class VaultItem extends Equatable {
  const VaultItem({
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

  @override
  List<Object?> get props => [id];

  static const String typeAccount = 'account';
  static const String typeNote = 'note';
  static const String typeUnknown = 'unknown';
}

class Account extends VaultItem {
  const Account({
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

  @override
  List<Object?> get props => [id];
}

class Note extends VaultItem {
  const Note({
    required super.name,
    required super.id,
    required super.notes,
    required super.description,
    super.type = VaultItem.typeNote,
  });

  @override
  List<Object?> get props => [id];
}
