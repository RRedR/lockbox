import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_event.dart';
import 'package:lockbox/business_logic/vault/vault_state.dart';
import 'package:lockbox/presentation/components/lockbox_button.dart';
import 'package:lockbox/presentation/components/lockbox_text_field.dart';
import 'package:lockbox/router/router.dart';

class UnlockVaultPage extends StatefulWidget {
  const UnlockVaultPage({super.key});

  @override
  State<UnlockVaultPage> createState() => _UnlockVaultPageState();
}

class _UnlockVaultPageState extends State<UnlockVaultPage> {
  bool _obscurePassword = true;
  final TextEditingController _masterPasswordController = TextEditingController(
    text: '',
  );

  @override
  void dispose() {
    _masterPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Unlock with your Master Password', maxLines: 2),
      ),
      body: BlocListener<VaultBloc, VaultState>(
        listenWhen: (VaultState previous, VaultState current) =>
            previous.status != current.status &&
            current.status == VaultStatus.unlocked,
        listener: (BuildContext context, VaultState state) =>
            Navigator.pushReplacementNamed(context, Routes.vault),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: LockboxTextField(
                      controller: _masterPasswordController,
                      hintText: 'Enter Master Password',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              LockboxButton(label: 'Unlock Vault', onPressed: _unlockVault),
            ],
          ),
        ),
      ),
    );
  }

  void _unlockVault() {
    final String masterPassword = _masterPasswordController.text.trim();
    if (masterPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your master password.')),
      );
      return;
    }

    context.read<VaultBloc>().add(UnlockVault(masterPassword: masterPassword));
  }
}
