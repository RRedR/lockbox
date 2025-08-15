import 'package:equatable/equatable.dart';
import 'package:lockbox/domain/model/vault.dart';

enum VaultStatus { initial, loading, locked, unlocked, error }

class VaultState extends Equatable {
  const VaultState({
    required this.status,
    this.hasVault = false,
    this.masterPassword,
    this.vault,
    this.error,
  });

  final VaultStatus status;
  final bool hasVault;
  final String? masterPassword;
  final Vault? vault;
  final String? error;

  @override
  List<Object?> get props => [status, hasVault, masterPassword, vault, error];

  VaultState copyWith({
    VaultStatus? status,
    bool? hasVault,
    String? masterPassword,
    Vault? vault,
    String? error,
  }) {
    return VaultState(
      status: status ?? this.status,
      hasVault: hasVault ?? this.hasVault,
      masterPassword: masterPassword ?? this.masterPassword,
      vault: vault ?? this.vault,
      error: error ?? this.error,
    );
  }
}
