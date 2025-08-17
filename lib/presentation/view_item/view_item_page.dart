import 'package:flutter/material.dart';
import 'package:lockbox/domain/model/vault_item.dart';
import 'package:lockbox/router/router.dart';
import 'package:lockbox/utils/ui_constants.dart';

class ViewItemPage extends StatefulWidget {
  const ViewItemPage({required this.item, super.key});

  final VaultItem item;

  @override
  State<ViewItemPage> createState() => _ViewItemPageState();
}

class _ViewItemPageState extends State<ViewItemPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.item.name,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actionsPadding: const EdgeInsets.symmetric(
          horizontal: Dimensions.size8,
        ),
        actions: _scaffoldActions(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimensions.size16,
            vertical: Dimensions.size24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [],
          ),
        ),
      ),
    );
  }

  List<Widget> _scaffoldActions() {
    return [
      IconButton(
        icon: const Icon(Icons.edit),
        onPressed: () {
          Navigator.pushNamed(context, Routes.editItem, arguments: widget.item);
        },
      ),
    ];
  }
}
