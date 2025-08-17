import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_event.dart';
import 'package:lockbox/domain/model/vault_item.dart';
import 'package:lockbox/l10n/app_localizations.dart';
import 'package:lockbox/presentation/components/lockbox_text_field.dart';
import 'package:lockbox/utils/ui_constants.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key, this.item});

  final Note? item;

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final TextEditingController _noteNameController = TextEditingController(
    text: '',
  );
  final TextEditingController _noteNotesController = TextEditingController(
    text: '',
  );

  @override
  void initState() {
    if (widget.item != null) {
      _noteNameController.text = widget.item!.name;
      _noteNotesController.text = widget.item!.notes;
    }
    super.initState();
  }

  @override
  void dispose() {
    _noteNameController.dispose();
    _noteNotesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          localizations.addNote,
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
                'type': VaultItem.typeNote,
                'description': _noteNotesController.text,
                'name': _noteNameController.text,
                'notes': _noteNotesController.text,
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
                controller: _noteNameController,
                hintText: localizations.noteName,
                canObscureText: false,
              ),
              const SizedBox(height: Dimensions.size24),
              LockboxTextField(
                controller: _noteNotesController,
                hintText: localizations.notes,
                canObscureText: false,
                minLines: 7,
                maxLines: null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
