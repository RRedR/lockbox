import 'package:lockbox/data/data_provider/db/database_provider.dart';
import 'package:lockbox/data/data_provider/local_storage/local_storage_provider.dart';
import 'package:lockbox/data/model/vault_item_entity.dart';
import 'package:lockbox/domain/model/vault.dart';
import 'package:lockbox/domain/model/vault_item.dart';
import 'package:lockbox/logger/logger.dart';
import 'package:uuid/uuid.dart';

class VaultRepository {
  const VaultRepository({
    required this.databaseProvider,
    required this.localStorageProvider,
  });

  final DatabaseProvider databaseProvider;
  final LocalStorageProvider localStorageProvider;

  Future<Vault> setMasterPassword({required String mpHash}) async {
    await localStorageProvider.setString(
      key: LocalStorageProvider.masterPasswordKey,
      value: mpHash,
    );
    LockboxLogger.instance.log(
      'Master password set in the repository.',
      level: LogLevel.debug,
    );
    return createVault(mpHash: mpHash);
  }

  Future<Vault> createVault({required String mpHash}) async {
    LockboxLogger.instance.log('Creating a new vault in the repository.');

    final Vault vault = Vault(id: Uuid().v4(), items: []);
    await databaseProvider.createVault(vault: vault, masterPassword: mpHash);

    LockboxLogger.instance.log(
      'Vault created and stored in the repository with ID: ${vault.id}',
      level: LogLevel.debug,
    );
    return vault;
  }

  Future<bool> hasVault() async {
    LockboxLogger.instance.log('Checking if vault exists in the repository.');
    return databaseProvider.hasVault();
  }

  Future<String?> getMasterPasswordHash() async {
    return await localStorageProvider.getString(
      key: LocalStorageProvider.masterPasswordKey,
      defaultValue: '',
    );
  }

  Future<Vault> getVault({required String mpHash}) async {
    return databaseProvider.getVault(masterPassword: mpHash);
  }

  Future<void> addItemToVault({
    required Map<String, dynamic> vaultItemData,
    required Vault vault,
    required String mpHash,
  }) async {
    try {
      vaultItemData['id'] = Uuid().v4().toString();
      final VaultItemEntity vaultItem = VaultItemEntity.fromJson(vaultItemData);
      vault.items.add(vaultItem);
      await _syncVault(vault: vault, mpHash: mpHash);
    } catch (error) {
      LockboxLogger.instance.log(
        'Failed to add item to vault: $vaultItemData ${error.toString()}',
        level: LogLevel.debug,
      );
      rethrow;
    }
  }

  Future<void> deleteItemFromVault({
    required VaultItem vaultItem,
    required Vault vault,
    required String mpHash,
  }) async {
    vault.items.removeWhere((item) => item.id == vaultItem.id);
    await _syncVault(vault: vault, mpHash: mpHash);
  }

  Future<void> _syncVault({
    required Vault vault,
    required String mpHash,
  }) async {
    await databaseProvider.syncVault(vault: vault, masterPassword: mpHash);
  }

  Future<Vault> unlockVault({required String mpHash}) async {
    await localStorageProvider.setString(
      key: LocalStorageProvider.masterPasswordKey,
      value: mpHash,
    );
    return getVault(mpHash: mpHash);
  }

  Future<void> lockVault() async {
    await localStorageProvider.clearStorage();
  }
}
