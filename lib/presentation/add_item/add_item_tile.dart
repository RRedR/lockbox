import 'package:flutter/material.dart';

class AddItemTile extends StatelessWidget {
  const AddItemTile({
    required this.text,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String text;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(leading: Icon(icon), title: Text(text), onTap: onTap);
  }
}
