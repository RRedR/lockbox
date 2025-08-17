import 'package:equatable/equatable.dart';
import 'package:lockbox/domain/model/vault.dart';
import 'package:lockbox/domain/model/vault_item.dart';

enum VaultStatus { initial, loading, locked, unlocked, itemAdded, error }

class VaultState extends Equatable {
  const VaultState({
    required this.status,
    this.hasVault = false,
    this.vaultQuery = '',
    this.masterPassword,
    this.vault,
    this.items,
    this.error,
  });

  final VaultStatus status;
  final String vaultQuery;
  final bool hasVault;
  final String? masterPassword;
  final Vault? vault;
  final List<VaultItem>? items;
  final String? error;

  @override
  List<Object?> get props => [
    status,
    hasVault,
    vaultQuery,
    masterPassword,
    vault,
    items,
    error,
  ];

  VaultState copyWith({
    VaultStatus? status,
    bool? hasVault,
    String? vaultQuery,
    String? masterPassword,
    Vault? vault,
    List<VaultItem>? items,
    String? error,
  }) {
    return VaultState(
      status: status ?? this.status,
      hasVault: hasVault ?? this.hasVault,
      vaultQuery: vaultQuery ?? this.vaultQuery,
      masterPassword: masterPassword ?? this.masterPassword,
      vault: vault ?? this.vault,
      items: items ?? this.items,
      error: error ?? this.error,
    );
  }
}
