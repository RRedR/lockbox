import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_event.dart';
import 'package:lockbox/business_logic/vault/vault_state.dart';
import 'package:lockbox/data/repository/vault_repository.dart';

class VaultBloc extends Bloc<VaultEvent, VaultState> {
  VaultBloc({required VaultRepository repository})
    : _repository = repository,
      super(const VaultState(status: VaultStatus.initial)) {
    on<QueryVaultState>(_onQueryVaultState);
    on<LockVault>(_onLockVault);
    on<UnlockVault>(_onUnlockVault);
  }

  Future<void> _onQueryVaultState(
    QueryVaultState event,
    Emitter<VaultState> emit,
  ) async {
    // TODO: implement
  }

  Future<void> _onLockVault(
    LockVault event,
    Emitter<VaultState> emit,
  ) async {
    // TODO: implement
  }

  Future<void> _onUnlockVault(
    UnlockVault event,
    Emitter<VaultState> emit,
  ) async {
    // TODO: implement
  }

  final VaultRepository _repository;
}
