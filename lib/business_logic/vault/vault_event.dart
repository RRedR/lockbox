import 'package:equatable/equatable.dart';

abstract class VaultEvent extends Equatable {
  const VaultEvent();
}

class GetVaultItems extends VaultEvent {
  const GetVaultItems();

  @override
  List<Object?> get props => [];
}

class QueryVaultState extends VaultEvent {
  const QueryVaultState();

  @override
  List<Object?> get props => [];
}

class SetMasterPassword extends VaultEvent {
  const SetMasterPassword({
    required this.masterPassword,
  });

  final String masterPassword;

  @override
  List<Object?> get props => [masterPassword];
}

class UnlockVault extends VaultEvent {
  const UnlockVault({
    required this.masterPassword,
  });

  final String masterPassword;

  @override
  List<Object?> get props => [masterPassword];
}

class LockVault extends VaultEvent {
  const LockVault();

  @override
  List<Object?> get props => [];
}

class AddItemToVault extends VaultEvent {
  const AddItemToVault({
    required this.item,
  });

  final Map<String, dynamic> item;

  @override
  List<Object?> get props => [item];
}

class SearchVaultItems extends VaultEvent {
  const SearchVaultItems({
    required this.query,
  });

  final String query;

  @override
  List<Object?> get props => [query];
}

