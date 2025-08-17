import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive/hive.dart';
import 'package:lockbox/app_bootstrap.dart';
import 'package:lockbox/data/model/vault_entity.dart';
import 'package:lockbox/domain/model/vault_item.dart';
import 'package:lockbox/l10n/app_localizations.dart';
import 'package:lockbox/presentation/add_item/add_account_page.dart';
import 'package:lockbox/presentation/add_item/add_note_page.dart';
import 'package:lockbox/presentation/edit_item/edit_item_page.dart';
import 'package:lockbox/presentation/set_master_password/set_master_password_page.dart';
import 'package:lockbox/presentation/unlock_with_master_password/unlock_vault_page.dart';
import 'package:lockbox/presentation/vault/vault_page.dart';
import 'package:lockbox/presentation/view_item/view_item_page.dart';
import 'package:lockbox/router/router.dart';

class Lockbox extends StatelessWidget {
  const Lockbox({required this.vaultBox, required this.hasVault, super.key});

  final Box<VaultEntity> vaultBox;
  final bool hasVault;

  @override
  Widget build(BuildContext context) {
    return AppBootstrap(
      vaultBox: vaultBox,
      child: MaterialApp(
        title: 'Lockbox',
        themeMode: ThemeMode.dark,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Color(0xff32a852),
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
        ),
        onGenerateRoute: onGenerateRoute,
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [
          Locale('en'),
        ],
      ),
    );
  }

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.initial:
        return MaterialPageRoute(
          builder: (_) => hasVault
              ? const UnlockVaultPage()
              : const SetMasterPasswordPage(),
          settings: settings,
        );
      case Routes.unlockVault:
        return MaterialPageRoute(
          builder: (_) => const UnlockVaultPage(),
          settings: settings,
        );
      case Routes.setMasterPassword:
        return MaterialPageRoute(
          builder: (_) => const SetMasterPasswordPage(),
          settings: settings,
        );
      case Routes.addAccount:
        return MaterialPageRoute(
          builder: (_) => const AddAccountPage(),
          settings: settings,
        );
      case Routes.addNote:
        return MaterialPageRoute(
          builder: (_) => const AddNotePage(),
          settings: settings,
        );
      case Routes.viewItem:
        return MaterialPageRoute(
          builder: (_) => ViewItemPage(item: settings.arguments as VaultItem),
          settings: settings,
        );
      case Routes.editItem:
        return MaterialPageRoute(
          builder: (_) => EditItemPage(item: settings.arguments as VaultItem),
          settings: settings,
        );
      case Routes.vault:
        return MaterialPageRoute(
          builder: (_) => const VaultPage(),
          settings: settings,
        );
      // Add other routes here as needed
      default:
        return null;
    }
  }
}
