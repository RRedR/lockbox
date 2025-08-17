import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lockbox/data/data_provider/db/database_provider.dart';
import 'package:lockbox/data/model/vault_entity.dart';
import 'package:lockbox/lockbox.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(VaultEntityAdapter());

  final Box<VaultEntity> vaultBox = await Hive.openBox<VaultEntity>(
    DatabaseProvider.vaultBoxKey,
  );

  runApp(
    Lockbox(
      vaultBox: vaultBox,
      hasVault: vaultBox.get(DatabaseProvider.mainVaultKey) != null,
    ),
  );
}
