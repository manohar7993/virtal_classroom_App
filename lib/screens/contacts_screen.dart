// lib/screens/contacts_screen.dart
import 'package:flutter/material.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> allContacts = const [
    {'name': 'Prof. Smith', 'role': 'Teacher'},
    {'name': 'Emma Wilson', 'role': 'Student'},
    {'name': 'Liam Chen', 'role': 'Student'},
  ];

  late List<Map<String, String>> filteredContacts;

  @override
  void initState() {
    super.initState();
    filteredContacts = allContacts;
    _searchController.addListener(() {
      _filterContacts(_searchController.text);
    });
  }

  void _filterContacts(String query) {
    setState(() {
      filteredContacts = allContacts
          .where((c) => c['name']!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search bar – placed right under the MainScreen AppBar
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search contacts...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              filled: true,
              fillColor: Colors.grey[100],
            ),
          ),
        ),

        // Contact list
        Expanded(
          child: ListView.builder(
            itemCount: filteredContacts.length,
            itemBuilder: (ctx, i) {
              final contact = filteredContacts[i];
              return ListTile(
                leading: CircleAvatar(
                  child: Text(contact['name']![0]),
                ),
                title: Text(contact['name']!),
                subtitle: Text(contact['role']!),
                trailing: const Icon(Icons.message, color: Colors.indigo),
                onTap: () {
                  // Open chat
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
