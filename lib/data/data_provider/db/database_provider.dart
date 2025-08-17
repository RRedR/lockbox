import 'package:hive/hive.dart';
import 'package:lockbox/data/data_provider/security/security_provider.dart';
import 'package:lockbox/data/model/vault_entity.dart';
import 'package:lockbox/domain/model/vault.dart';
import 'package:lockbox/exceptions/no_vault_found_exception.dart';
import 'package:lockbox/logger/logger.dart';

class DatabaseProvider {
  const DatabaseProvider({
    required this.vaultBox,
    required this.securityProvider,
  });

  final Box<VaultEntity> vaultBox;
  final SecurityProvider securityProvider;

  Future<void> createVault({
    required Vault vault,
    required String masterPassword,
  }) async {
    final VaultEntity vaultEntity = await securityProvider.encryptVault(
      vault: vault,
      masterPassword: masterPassword,
    );
    await vaultBox.put(mainVaultKey, vaultEntity);
  }

  Future<bool> hasVault() async {
    final VaultEntity? vaultEntity = vaultBox.get(mainVaultKey);
    return vaultEntity != null;
  }

  Future<Vault> getVault({required String masterPassword}) {
    final VaultEntity? vaultEntity = vaultBox.get(mainVaultKey);
    if (vaultEntity == null) {
      LockboxLogger.instance.log(
        'No vault found in the repository.',
        level: LogLevel.debug,
      );
      throw NoVaultFoundException();
    }
    return securityProvider.decryptVault(vaultEntity, masterPassword);
  }

  Future<void> syncVault({
    required Vault vault,
    required String masterPassword,
  }) async {
    final VaultEntity vaultEntity = await securityProvider.encryptVault(
      vault: vault,
      masterPassword: masterPassword,
    );
    await vaultBox.put(mainVaultKey, vaultEntity);
  }

  static const String mainVaultKey = 'mainVault';
  static const String vaultBoxKey = 'vaultBox';
}
