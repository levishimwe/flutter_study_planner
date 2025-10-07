import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final StorageService _storageService = StorageService();
  bool _remindersEnabled = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final enabled = await _storageService.getRemindersEnabled();
    setState(() {
      _remindersEnabled = enabled;
    });
  }

  Future<void> _toggleReminders(bool value) async {
    await _storageService.setRemindersEnabled(value);
    setState(() {
      _remindersEnabled = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: ListTile(
                title: Text('Enable Reminders'),
                subtitle: Text('Get notified about upcoming tasks'),
                trailing: Switch(
                  value: _remindersEnabled,
                  onChanged: _toggleReminders,
                ),
              ),
            ),
            SizedBox(height: 16),
            Card(
              child: ListTile(
                title: Text('Storage Method'),
                subtitle: Text('SharedPreferences (JSON)'),
                leading: Icon(Icons.storage),
              ),
            ),
            SizedBox(height: 16),
            Card(
              child: ListTile(
                title: Text('App Version'),
                subtitle: Text('1.0.0'),
                leading: Icon(Icons.info),
              ),
            ),
          ],
        ),
      ),
    );
  }
}