// lib/screens/main_screen.dart
import 'package:flutter/material.dart';
import 'package:virtual_classroom_app/screens/chat_list_screen.dart';
import 'package:virtual_classroom_app/screens/contacts_screen.dart';
import 'package:virtual_classroom_app/screens/courses_screen.dart';
import 'package:virtual_classroom_app/screens/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Titles for the **single** AppBar
  static const List<String> _appBarTitles = [
    'Courses', // <-- this will be the only title you see
    'Messages',
    'Contacts',
    'Profile',
  ];

  static final List<Widget> _screens = [
    const CoursesScreen(),
    const ChatListScreen(),
    const ContactsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ONE AND ONLY AppBar
      appBar: AppBar(
        automaticallyImplyLeading: false, // <-- no back arrow
        title: Text(_appBarTitles[_selectedIndex]),
        backgroundColor: _selectedIndex == 1 ? Colors.indigo : null,
        foregroundColor: _selectedIndex == 1 ? Colors.white : null,
        actions: _selectedIndex == 1
            ? [
                IconButton(
                  icon: const Icon(Icons.message),
                  onPressed: () {
                    // Start new chat
                  },
                ),
              ]
            : null,
      ),
      body: _screens[_selectedIndex],
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton(
              backgroundColor: Colors.indigo,
              child: const Icon(Icons.message, color: Colors.white),
              onPressed: () {
                // Start new chat
              },
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.book), label: 'Courses'),
          NavigationDestination(icon: Icon(Icons.chat), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.people), label: 'Contacts'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
