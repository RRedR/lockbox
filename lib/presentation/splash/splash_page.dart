
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_event.dart';
import 'package:lockbox/business_logic/vault/vault_state.dart';
import 'package:lockbox/presentation/loading/loading_page.dart';
import 'package:lockbox/router/router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    context.read<VaultBloc>().add(const QueryVaultState());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VaultBloc, VaultState>(
      listener: (context, state) {
        if (state.status == VaultStatus.unlocked) {
          Navigator.pushReplacementNamed(context, Routes.vault);
        } else if (state.status == VaultStatus.locked) {
          if (state.hasVault == true) {
            Navigator.pushReplacementNamed(context, Routes.unlockVault);
          } else {
            Navigator.pushReplacementNamed(context, Routes.setMasterPassword);
          }
        }
      },
      child: const LoadingPage(),
    );
  }
}