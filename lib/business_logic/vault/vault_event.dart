import 'package:equatable/equatable.dart';

abstract class VaultEvent extends Equatable {
  const VaultEvent();
}

class QueryVaultState extends VaultEvent {
  const QueryVaultState();

  @override
  List<Object?> get props => [];
}

class UnlockVault extends VaultEvent {
  const UnlockVault();

  @override
  List<Object?> get props => [];
}

class LockVault extends VaultEvent {
  const LockVault();

  @override
  List<Object?> get props => [];
}
