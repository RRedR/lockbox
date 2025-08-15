import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:hive/hive.dart';
import 'package:lockbox/data/data_provider/db/database_provider.dart';
import 'package:lockbox/data/data_provider/local_storage/local_storage_provider.dart';
import 'package:lockbox/data/model/vault_entity.dart';
import 'package:lockbox/domain/model/vault.dart';
import 'package:lockbox/domain/model/vault_item.dart';
import 'package:lockbox/logger/logger.dart';
import 'package:uuid/uuid.dart';

class VaultRepository {
  const VaultRepository({
    required this.vaultBox,
    required this.databaseProvider,
    required this.localStorageProvider,
  });

  final Box<VaultEntity> vaultBox;
  final DatabaseProvider databaseProvider;
  final LocalStorageProvider localStorageProvider;

  Future<Vault> createVault({required String masterPassword}) async {
    LockboxLogger.instance.log('Creating a new vault in the repository.');

    final Vault vault = Vault(id: Uuid().v4(), items: []);
    await databaseProvider.createVault(
      vault: vault,
      masterPassword: masterPassword,
    );

    LockboxLogger.instance.log(
      'Vault created and stored in the repository with ID: ${vault.id}',
      level: LogLevel.debug,
    );
    return vault;
  }

  Future<bool> hasVault() async {
    LockboxLogger.instance.log('Checking if vault exists in the repository.');
    final VaultEntity? vaultEntity = vaultBox.get('mainVault');
    return vaultEntity != null;
  }

  Future<Vault> getVault({required String masterPassword}) async {
    return databaseProvider.getVault(masterPassword: masterPassword);
  }

  Future<void> addItemToVault({
    required Map<String, dynamic> vaultItemData,
    required Vault vault,
    required String masterPassword,
  }) async {
    try {
      vaultItemData['id'] = Uuid().v4().toString();
      final VaultItem vaultItem = VaultItem.fromJson(vaultItemData);
      vault.items.add(vaultItem);
      await _syncVault(vault: vault, masterPassword: masterPassword);
    } catch (error) {
      LockboxLogger.instance.log(
        'Failed to add item to vault',
        level: LogLevel.debug,
      );
      rethrow;
    }
  }

  Future<void> deleteItemFromVault({
    required VaultItem vaultItem,
    required Vault vault,
    required String masterPassword,
  }) async {
    vault.items.removeWhere((item) => item.id == vaultItem.id);
    await _syncVault(vault: vault, masterPassword: masterPassword);
  }

  Future<void> _syncVault({
    required Vault vault,
    required String masterPassword,
  }) async {
    await databaseProvider.syncVault(
      vault: vault,
      masterPassword: masterPassword,
    );
  }

  Future<Vault> unlockVault({required String masterPassword}) async {
    final String mpHash = sha256
        .convert(utf8.encode(masterPassword))
        .toString();
    await localStorageProvider.setString(
      key: LocalStorageProvider.masterPasswordKey,
      value: mpHash,
    );
    return getVault(masterPassword: mpHash);
  }

  Future<void> lockVault() async {
    await localStorageProvider.clearStorage();
  }
}
