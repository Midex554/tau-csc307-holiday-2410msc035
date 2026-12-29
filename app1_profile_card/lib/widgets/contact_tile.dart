import 'package:flutter/material.dart';
import '../models/student.dart';

class ContactTile extends StatelessWidget {
  final Contact contact;

  const ContactTile({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(contact.icon),
      title: Text(contact.label),
      subtitle: Text(contact.value),
    );
  }
}