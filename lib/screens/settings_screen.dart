import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:virtual_classroom_app/screens/profile_screen.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: const Center(child: Text('Edit Profile Page')),
    );
  }
}

class PrivacySettingsScreen extends StatelessWidget {
  const PrivacySettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Settings')),
      body: const Center(child: Text('Privacy Settings Page')),
    );
  }
}

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: const Center(child: Text('Help & Support Page')),
    );
  }
}

// Main Settings Screen
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  SettingsScreenState createState() => SettingsScreenState();
}

class SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _darkMode = false;
  bool _autoPlayVideos = true;
  bool _progressUpdates = true;
  bool _backupData = true;
  bool _downloadOffline = false;
  String _selectedLanguage = 'English';

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notifications = prefs.getBool('notifications') ?? true;
      _darkMode = prefs.getBool('darkMode') ?? false;
      _autoPlayVideos = prefs.getBool('autoPlayVideos') ?? true;
      _progressUpdates = prefs.getBool('progressUpdates') ?? true;
      _backupData = prefs.getBool('backupData') ?? true;
      _downloadOffline = prefs.getBool('downloadOffline') ?? false;
      _selectedLanguage = prefs.getString('selectedLanguage') ?? 'English';
    });
  }

  Future<void> _savePreference(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is String) {
      await prefs.setString(key, value);
    }
  }

  void _toggleDarkMode(bool value) {
    setState(() {
      _darkMode = value;
    });
    _savePreference('darkMode', value);
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _darkMode
          ? ThemeData.dark().copyWith(
              primaryColor: Colors.indigo,
              cardColor: Colors.grey[800],
              scaffoldBackgroundColor: Colors.grey[900],
            )
          : ThemeData.light().copyWith(
              primaryColor: Colors.indigo,
              cardColor: Colors.white,
              scaffoldBackgroundColor: Colors.grey[50],
            ),
      child: Scaffold(
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 92, 130, 245),
                  Color.fromARGB(255, 7, 61, 105)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text('Settings',
              style: TextStyle(fontWeight: FontWeight.bold)),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSection(
                title: 'Account',
                children: [
                  _buildNavTile('Edit Profile', Icons.person, () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const ProfileScreen()));
                  }),
                  _buildNavTile('Privacy Settings', Icons.security, () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const PrivacySettingsScreen()));
                  }),
                ],
              ),
              const SizedBox(height: 16),
              _buildSection(
                title: 'Notifications',
                children: [
                  _buildSwitchTile(
                      'Workout Reminders', Icons.notifications, _notifications,
                      (val) {
                    setState(() => _notifications = val);
                    _savePreference('notifications', val);
                  }),
                  _buildSwitchTile(
                      'Progress Updates', Icons.trending_up, _progressUpdates,
                      (val) {
                    setState(() => _progressUpdates = val);
                    _savePreference('progressUpdates', val);
                  }),
                ],
              ),
              const SizedBox(height: 16),
              _buildSection(
                title: 'Appearance',
                children: [
                  _buildSwitchTile(
                      'Dark Mode', Icons.dark_mode, _darkMode, _toggleDarkMode),
                  _buildSwitchTile(
                      'Auto-Play Videos', Icons.play_circle, _autoPlayVideos,
                      (val) {
                    setState(() => _autoPlayVideos = val);
                    _savePreference('autoPlayVideos', val);
                  }),
                  _buildDropdownTile(
                    'Language',
                    Icons.language,
                    _selectedLanguage,
                    const ['English', 'Spanish', 'French', 'German'],
                    (val) {
                      if (val != null) {
                        setState(() => _selectedLanguage = val);
                        _savePreference('selectedLanguage', val);
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildSection(
                title: 'Data & Storage',
                children: [
                  _buildSwitchTile('Backup Data', Icons.cloud, _backupData,
                      (val) {
                    setState(() => _backupData = val);
                    _savePreference('backupData', val);
                  }),
                  _buildSwitchTile(
                      'Download Offline', Icons.download, _downloadOffline,
                      (val) {
                    setState(() => _downloadOffline = val);
                    _savePreference('downloadOffline', val);
                  }),
                ],
              ),
              const SizedBox(height: 16),
              _buildSection(
                title: 'About',
                children: [
                  _buildListTile(
                      title: 'App Version',
                      subtitle: '1.2.3',
                      icon: Icons.info),
                  _buildNavTile('Help & Support', Icons.help, () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const HelpSupportScreen()));
                  }),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Widgets
  Widget _buildSection(
      {required String title, required List<Widget> children}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ExpansionTile(
        title: Text(title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        childrenPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: children,
      ),
    );
  }

  Widget _buildSwitchTile(
      String title, IconData icon, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      secondary: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      value: value,
      onChanged: onChanged,
      activeColor: Colors.indigo,
    );
  }

  Widget _buildDropdownTile(String title, IconData icon, String value,
      List<String> items, Function(String?) onChanged) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      trailing: DropdownButton<String>(
        value: value,
        underline: const SizedBox(),
        items: items
            .map((item) => DropdownMenuItem(value: item, child: Text(item)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildListTile(
      {required String title, String? subtitle, required IconData icon}) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      subtitle: subtitle != null
          ? Text(subtitle, style: TextStyle(color: Colors.grey[600]))
          : null,
    );
  }

  Widget _buildNavTile(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
