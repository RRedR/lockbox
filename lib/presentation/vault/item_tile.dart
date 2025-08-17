import 'package:flutter/material.dart';
import 'package:lockbox/domain/model/vault_item.dart';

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
      subtitle: Text(description.isEmpty ? type.toUpperCase() : description),
      trailing: Icon(Icons.chevron_right),
      onTap: onTap,
    );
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
