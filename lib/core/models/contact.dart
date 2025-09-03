import 'dart:io';

class Contact {
  final String name;
  final String email;
  final String phone;
  File? image;

  Contact({
    required this.name,
    required this.email,
    required this.phone,
    this.image,
  });

  static List<Contact> contacts = [];
}
