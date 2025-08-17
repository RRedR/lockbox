import 'package:flutter/material.dart';
import 'package:lockbox/domain/model/vault_item.dart';
import 'package:lockbox/presentation/add_item/add_account_page.dart';

class EditItemPage extends StatelessWidget {
  const EditItemPage({super.key, required this.item});

  final VaultItem item;

  @override
  Widget build(BuildContext context) {
    if (item.type == VaultItem.typeAccount) {
      return AddAccountPage(item: item as Account);
    } else {
      // Handle other item types or show an error
      // TODO: Implement editing for other item types
      return Scaffold(
        appBar: AppBar(title: const Text('Edit Item')),
        body: Center(
          child: Text('Editing ${item.type} items is not supported yet.'),
        ),
      );
    }
  }
}
