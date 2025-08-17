import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_event.dart';
import 'package:lockbox/domain/model/vault_item.dart';
import 'package:lockbox/l10n/app_localizations.dart';
import 'package:lockbox/presentation/components/lockbox_text_field.dart';
import 'package:lockbox/utils/ui_constants.dart';

class AddAccountPage extends StatefulWidget {
  const AddAccountPage({super.key, this.item});

  final Account? item;

  @override
  State<AddAccountPage> createState() => _AddAccountPageState();
}

class _AddAccountPageState extends State<AddAccountPage> {
  final TextEditingController _accountNameController = TextEditingController(
    text: '',
  );
  final TextEditingController _accountPasswordController =
      TextEditingController(text: '');
  final TextEditingController _accountUsernameController =
      TextEditingController(text: '');
  final TextEditingController _accountUrlController = TextEditingController(
    text: '',
  );
  final TextEditingController _accountNotesController = TextEditingController(
    text: '',
  );

  @override
  void initState() {
    if (widget.item != null) {
      _accountNameController.text = widget.item!.name;
      _accountUsernameController.text = widget.item!.username;
      _accountPasswordController.text = widget.item!.password;
      _accountUrlController.text = widget.item!.url;
      _accountNotesController.text = widget.item!.notes;
    }
    super.initState();
  }

  @override
  void dispose() {
    _accountNameController.dispose();
    _accountUsernameController.dispose();
    _accountPasswordController.dispose();
    _accountUrlController.dispose();
    _accountNotesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          localizations.addAccount,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actionsPadding: const EdgeInsets.symmetric(
          horizontal: Dimensions.size8,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              final Map<String, dynamic> itemData = {
                'id': '',
                'type': VaultItem.typeAccount,
                'description': _accountUsernameController.text,
                'name': _accountNameController.text,
                'username': _accountUsernameController.text,
                'password': _accountPasswordController.text,
                'url': _accountUrlController.text,
                'notes': _accountNotesController.text,
              };

              if (widget.item != null) {
                itemData['id'] = widget.item!.id;
                // TODO: edit item logic
              } else {
                context.read<VaultBloc>().add(AddItemToVault(item: itemData));
              }
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimensions.size16,
            vertical: Dimensions.size24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LockboxTextField(
                controller: _accountNameController,
                hintText: localizations.accountName,
                canObscureText: false,
              ),
              const SizedBox(height: Dimensions.size24),
              LockboxTextField(
                controller: _accountUsernameController,
                hintText: localizations.username,
                canObscureText: false,
              ),
              const SizedBox(height: Dimensions.size12),
              LockboxTextField(
                controller: _accountPasswordController,
                hintText: localizations.password,
              ),
              const SizedBox(height: Dimensions.size12),
              LockboxTextField(
                controller: _accountUrlController,
                hintText: localizations.url,
                canObscureText: false,
              ),
              const SizedBox(height: Dimensions.size12),
              LockboxTextField(
                controller: _accountNotesController,
                hintText: localizations.notes,
                canObscureText: false,
                minLines: 5,
                maxLines: null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
