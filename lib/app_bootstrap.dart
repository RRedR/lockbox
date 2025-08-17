import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive/hive.dart';
import 'package:lockbox/business_logic/vault/vault_bloc.dart';
import 'package:lockbox/data/data_provider/db/database_provider.dart';
import 'package:lockbox/data/data_provider/local_storage/local_storage_provider.dart';
import 'package:lockbox/data/data_provider/security/security_provider.dart';
import 'package:lockbox/data/model/vault_entity.dart';
import 'package:lockbox/data/repository/vault_repository.dart';

class AppBootstrap extends StatelessWidget {
  const AppBootstrap({required this.child, required this.vaultBox, super.key});

  final Widget child;
  final Box<VaultEntity> vaultBox;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: repositoryProviders,
      child: MultiBlocProvider(providers: blocProviders, child: child),
    );
  }

  List<RepositoryProvider<dynamic>> get repositoryProviders {
    return <RepositoryProvider<dynamic>>[
      RepositoryProvider<SecurityProvider>(create: (_) => SecurityProvider()),
      RepositoryProvider<DatabaseProvider>(
        create: (BuildContext context) => DatabaseProvider(
          vaultBox: vaultBox,
          securityProvider: context.read<SecurityProvider>(),
        ),
      ),
      RepositoryProvider<LocalStorageProvider>(
        create: (BuildContext context) => LocalStorageProvider(
          secureStorage: FlutterSecureStorage(
            aOptions: const AndroidOptions(encryptedSharedPreferences: true),
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock,
            ),
          ),
        ),
      ),
      RepositoryProvider<VaultRepository>(
        create: (BuildContext context) => VaultRepository(
          databaseProvider: context.read<DatabaseProvider>(),
          localStorageProvider: context.read<LocalStorageProvider>(),
        ),
      ),
    ];
  }

  List<BlocProvider<dynamic>> get blocProviders {
    return <BlocProvider<dynamic>>[
      BlocProvider<VaultBloc>(
        create: (context) =>
            VaultBloc(repository: context.read<VaultRepository>()),
      ),
    ];
  }
}
