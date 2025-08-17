import 'package:flutter/material.dart';
import 'package:lockbox/domain/model/vault_item.dart';
import 'package:lockbox/l10n/app_localizations.dart';

class ItemTile extends StatelessWidget {
  const ItemTile({
    required this.text,
    required this.description,
    required this.type,
    required this.onTap,
    super.key,
  });

  final String text;
  final String description;
  final String type;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(_mapTypeToIcon(type)),
      title: Text(text),
      subtitle: Text(
        description.isEmpty ? _typeToDescription(type, context) : description,
      ),
      trailing: Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  String _typeToDescription(String type, BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    switch (type) {
      case VaultItem.typeAccount:
        return localizations.account;
      case VaultItem.typeNote:
        return localizations.note;
      default:
        return localizations.unknownType;
    }
  }

  IconData _mapTypeToIcon(String type) {
    switch (type) {
      case VaultItem.typeAccount:
        return Icons.person;
      case VaultItem.typeNote:
        return Icons.note;
      default:
        return Icons.help_outline; // Fallback icon
    }
  }
}
