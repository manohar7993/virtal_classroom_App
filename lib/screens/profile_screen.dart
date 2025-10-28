// screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:virtual_classroom_app/screens/login_screen.dart';
import 'package:virtual_classroom_app/screens/settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/profile.jpg')),
          const SizedBox(height: 16),
          const Text('Alex Johnson',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text('Student ID: STU-2024',
              style: TextStyle(color: Colors.grey[600])),
          const SizedBox(height: 30),
          _buildOptionTile(Icons.settings, 'Settings', () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => SettingsScreen()));
          }),
          _buildOptionTile(Icons.logout, 'Logout', () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => LoginScreen()));
          }, color: Colors.red),
        ],
      ),
    );
  }

  Widget _buildOptionTile(IconData icon, String title, VoidCallback onTap,
      {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.indigo),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
