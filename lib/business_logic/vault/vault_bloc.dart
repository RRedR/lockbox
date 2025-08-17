import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_event.dart';
import 'package:lockbox/business_logic/vault/vault_state.dart';
import 'package:lockbox/data/repository/vault_repository.dart';
import 'package:lockbox/domain/model/vault.dart';
import 'package:lockbox/domain/model/vault_item.dart';

class VaultBloc extends Bloc<VaultEvent, VaultState> {
  VaultBloc({required VaultRepository repository})
    : _repository = repository,
      super(const VaultState(status: VaultStatus.initial)) {
    on<GetVaultItems>(_onGetVaultItems);
    on<QueryVaultState>(_onQueryVaultState);
    on<LockVault>(_onLockVault);
    on<UnlockVault>(_onUnlockVault);
    on<SetMasterPassword>(_onSetMasterPassword);
    on<AddItemToVault>(_onAddItemToVault);
    on<SearchVaultItems>(_onSearchVaultItems);
  }

  Future<void> _onGetVaultItems(
    GetVaultItems event,
    Emitter<VaultState> emit,
  ) async {
    try {
      emit(state.copyWith(status: VaultStatus.loading));
      final bool hasVault = await _repository.hasVault();
      if (!hasVault) {
        emit(state.copyWith(status: VaultStatus.locked, hasVault: false));
        return;
      }
      final Vault vault = await _repository.getVault(
        masterPassword: state.masterPassword ?? '',
      );
      emit(
        state.copyWith(
          status: VaultStatus.unlocked,
          hasVault: true,
          vault: vault,
          items: vault.items
              .map((entity) => entity.toVaultItem())
              .where(
                (item) =>
                    item.name.contains(state.vaultQuery) ||
                    item.description.contains(state.vaultQuery),
              )
              .toList(),
        ),
      );
    } catch (error) {
      emit(state.copyWith(status: VaultStatus.error, error: error.toString()));
    }
  }

  Future<void> _onQueryVaultState(
    QueryVaultState event,
    Emitter<VaultState> emit,
  ) async {
    // TODO: implement
  }

  Future<void> _onLockVault(LockVault event, Emitter<VaultState> emit) async {
    // TODO: implement
  }

  Future<void> _onUnlockVault(
    UnlockVault event,
    Emitter<VaultState> emit,
  ) async {
    try {
      emit(state.copyWith(status: VaultStatus.loading));
      final bool hasVault = await _repository.hasVault();
      final Vault vault = await _repository.getVault(
        masterPassword: event.masterPassword,
      );
      emit(
        state.copyWith(
          status: VaultStatus.unlocked,
          hasVault: hasVault,
          vault: vault,
          items: vault.items
              .map((entity) => entity.toVaultItem())
              .where(
                (item) =>
                    item.name.contains(state.vaultQuery) ||
                    item.description.contains(state.vaultQuery),
              )
              .toList(),
          masterPassword: event.masterPassword,
        ),
      );
    } catch (error) {
      emit(state.copyWith(status: VaultStatus.error, error: error.toString()));
    }
  }

  Future<void> _onSetMasterPassword(
    SetMasterPassword event,
    Emitter<VaultState> emit,
  ) async {
    try {
      emit(state.copyWith(status: VaultStatus.loading));
      final Vault vault = await _repository.createVault(
        masterPassword: event.masterPassword,
      );
      emit(
        state.copyWith(
          status: VaultStatus.unlocked,
          hasVault: true,
          vault: vault,
          masterPassword: event.masterPassword,
        ),
      );
    } catch (error) {
      emit(state.copyWith(status: VaultStatus.error, error: error.toString()));
    }
  }

  Future<void> _onAddItemToVault(
    AddItemToVault event,
    Emitter<VaultState> emit,
  ) async {
    try {
      if (state.vault == null || state.masterPassword == null) {
        throw Exception('Vault or master password is not set.');
      }

      final Vault vault = state.vault!;
      await _repository.addItemToVault(
        vaultItemData: event.item,
        vault: vault,
        masterPassword: state.masterPassword!,
      );
      emit(
        state.copyWith(
          status: VaultStatus.itemAdded,
          vault: vault,
          items: vault.items
              .map((entity) => entity.toVaultItem())
              .where(
                (item) =>
                    item.name.contains(state.vaultQuery) ||
                    item.description.contains(state.vaultQuery),
              )
              .toList(),
        ),
      );
    } catch (error) {
      emit(state.copyWith(status: VaultStatus.error, error: error.toString()));
    }
  }

  Future<void> _onSearchVaultItems(
    SearchVaultItems event,
    Emitter<VaultState> emit,
  ) async {
    if (state.vault == null) {
      emit(state.copyWith(status: VaultStatus.error, error: 'No vault found.'));
      return;
    }

    final List<VaultItem> filteredItems = state.vault!.items
        .map((entity) => entity.toVaultItem())
        .where(
          (item) =>
              item.name.contains(event.query) ||
              item.description.contains(event.query),
        )
        .toList();

    emit(state.copyWith(items: filteredItems, vaultQuery: event.query));
  }

  final VaultRepository _repository;
}
