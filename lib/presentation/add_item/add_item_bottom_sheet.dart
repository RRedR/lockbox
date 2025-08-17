import 'package:flutter/material.dart';
import 'package:lockbox/l10n/app_localizations.dart';
import 'package:lockbox/presentation/add_item/add_item_tile.dart';
import 'package:lockbox/router/router.dart';
import 'package:lockbox/utils/ui_constants.dart';

class AddItemBottomSheet extends StatelessWidget {
  const AddItemBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AddItemTile(
            text: localizations.addAccount,
            icon: Icons.person_add,
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, Routes.addAccount);
            },
          ),
          Divider(thickness: Dimensions.size1, height: Dimensions.size1),
          AddItemTile(
            text: localizations.addNote,
            icon: Icons.note_add,
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, Routes.addNote);
            },
          ),
        ],
      ),
    );
  }
}
