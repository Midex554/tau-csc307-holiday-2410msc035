import 'package:flutter/material.dart';

class Contact {
  final IconData icon;
  final String label;
  final String value;

  const Contact({
    required this.icon,
    required this.label,
    required this.value,
  });
}

class Student {
  final String name;
  final String matricNo;
  final String department;
  final String level;
  final String bio;
  final List<Contact> contacts;

  const Student({
    required this.name,
    required this.matricNo,
    required this.department,
    required this.level,
    required this.bio,
    required this.contacts,
  });

  String get initials {
    final parts = name.split(' ').where((p) => p.isNotEmpty).take(2);
    return parts.map((p) => p[0].toUpperCase()).join();
  }
}