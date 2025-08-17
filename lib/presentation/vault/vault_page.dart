import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_bloc.dart';
import 'package:lockbox/business_logic/vault/vault_event.dart';
import 'package:lockbox/business_logic/vault/vault_state.dart';
import 'package:lockbox/domain/model/vault_item.dart';
import 'package:lockbox/l10n/app_localizations.dart';
import 'package:lockbox/presentation/add_item/add_item_bottom_sheet.dart';
import 'package:lockbox/presentation/vault/item_tile.dart';
import 'package:lockbox/router/router.dart';
import 'package:lockbox/utils/ui_constants.dart';

class VaultPage extends StatefulWidget {
  const VaultPage({super.key});

  @override
  State<VaultPage> createState() => _VaultPageState();
}

class _VaultPageState extends State<VaultPage> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController(
    text: '',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _scaffoldTitle(),
        actionsPadding: const EdgeInsets.symmetric(
          horizontal: Dimensions.size16,
        ),
        actions: _scaffoldActions(),
      ),
      body: BlocBuilder<VaultBloc, VaultState>(
        builder: (BuildContext context, VaultState state) {
          final List<VaultItem> items = state.items ?? [];
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  itemCount: items.length,
                  itemBuilder: (BuildContext context, int index) {
                    final VaultItem item = items[index];
                    return ItemTile(
                      text: item.name,
                      description: item.description,
                      type: item.type,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          Routes.viewItem,
                          arguments: item,
                        );
                      },
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return Divider(
                      thickness: Dimensions.size1,
                      height: Dimensions.size1,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  List<Widget> _scaffoldActions() {
    final List<Widget> actions = [
      IconButton(
        icon: Icon(_isSearching ? Icons.close : Icons.search),
        onPressed: () {
          setState(() {
            if (_isSearching) {
              _searchController.clear();
              context.read<VaultBloc>().add(SearchVaultItems(query: ''));
            }
            _isSearching = !_isSearching;
          });
        },
      ),
    ];

    if (!_isSearching) {
      actions.add(
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(Dimensions.size16),
                ),
              ),
              builder: (BuildContext context) {
                return const AddItemBottomSheet();
              },
            );
          },
        ),
      );
    }

    return actions;
  }

  Widget _scaffoldTitle() {
    return _isSearching
        ? _buildSearchField()
        : Text(
            AppLocalizations.of(context)!.vault,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      autofocus: true,
      onTapOutside: (_) {
        FocusScope.of(context).unfocus();
      },
      decoration: InputDecoration(
        hintText: AppLocalizations.of(context)!.search,
        border: InputBorder.none,
      ),
      style: TextStyle(color: Colors.white, fontSize: 18),
      onChanged: (query) {
        // Handle search logic here
        context.read<VaultBloc>().add(SearchVaultItems(query: query));
      },
    );
  }
}
