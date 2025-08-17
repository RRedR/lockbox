import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_event.dart';
import 'package:lockbox/business_logic/vault/vault_state.dart';
import 'package:lockbox/l10n/app_localizations.dart';
import 'package:lockbox/presentation/components/lockbox_button.dart';
import 'package:lockbox/presentation/components/lockbox_text_field.dart';
import 'package:lockbox/router/router.dart';

class SetMasterPasswordPage extends StatefulWidget {
  const SetMasterPasswordPage({super.key});

  @override
  State<SetMasterPasswordPage> createState() => _SetMasterPasswordPageState();
}

class _SetMasterPasswordPageState extends State<SetMasterPasswordPage> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(localizations.setMasterPassword)),
      body: BlocListener<VaultBloc, VaultState>(
        listenWhen: (previous, current) =>
            previous.status != current.status &&
            current.status == VaultStatus.unlocked,
        listener: (context, state) =>
            Navigator.pushReplacementNamed(context, Routes.vault),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        LockboxTextField(
                          controller: _passwordController,
                          hintText: localizations.enterMasterPassword,
                        ),
                        const SizedBox(height: 16),
                        LockboxTextField(
                          controller: _confirmPasswordController,
                          hintText: localizations.confirmMasterPassword,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              LockboxButton(
                label: localizations.setMasterPassword,
                onPressed: _setMasterPassword,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _setMasterPassword() {
    if (_passwordController.text == _confirmPasswordController.text) {
      context.read<VaultBloc>().add(
        SetMasterPassword(masterPassword: _passwordController.text),
      );
    } else {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.passwordsDoNotMatch),
        ),
      );
    }
  }
}
