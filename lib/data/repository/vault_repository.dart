import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:hive/hive.dart';
import 'package:lockbox/data/data_provider/db/database_provider.dart';
import 'package:lockbox/data/data_provider/local_storage/local_storage_provider.dart';
import 'package:lockbox/data/model/vault_entity.dart';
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

  Future<Vault> createVault({required String masterPassword}) async {
    LockboxLogger.instance.log('Creating a new vault in the repository.');

    final Vault vault = Vault(id: Uuid().v4(), items: []);
    final String mpHash = sha256
        .convert(utf8.encode(masterPassword))
        .toString();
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

  Future<Vault> getVault({required String masterPassword}) async {
    final String mpHash = sha256
        .convert(utf8.encode(masterPassword))
        .toString();
    return databaseProvider.getVault(masterPassword: mpHash);
  }

  Future<void> addItemToVault({
    required Map<String, dynamic> vaultItemData,
    required Vault vault,
    required String masterPassword,
  }) async {
    try {
      vaultItemData['id'] = Uuid().v4().toString();
      final VaultItemEntity vaultItem = VaultItemEntity.fromJson(vaultItemData);
      vault.items.add(vaultItem);
      await _syncVault(vault: vault, masterPassword: masterPassword);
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
    required String masterPassword,
  }) async {
    vault.items.removeWhere((item) => item.id == vaultItem.id);
    await _syncVault(vault: vault, masterPassword: masterPassword);
  }

  Future<void> _syncVault({
    required Vault vault,
    required String masterPassword,
  }) async {
    final String mpHash = sha256
        .convert(utf8.encode(masterPassword))
        .toString();
    await databaseProvider.syncVault(
      vault: vault,
      masterPassword: mpHash,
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
