import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'services/notification_service.dart';
import 'auth_screen.dart';
import 'tabs/notifications_tab.dart';
import 'tabs/photo_tab.dart';
import 'tabs/text_tab.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  final _tabs = const [NotificationsTab(), PhotoTab(), TextTab()];

  @override
  void initState() {
    super.initState();
    NotificationService.instance.init();
  }

  @override
  Widget build(BuildContext context) {
    final titles = ['Notifications', 'Photo', 'Text'];
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_index]),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (!mounted) return;
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const AuthScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: _tabs[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.notifications),
            label: 'Notify',
          ),
          NavigationDestination(
            icon: Icon(Icons.photo_camera_back),
            label: 'Photo',
          ),
          NavigationDestination(icon: Icon(Icons.text_fields), label: 'Text'),
        ],
      ),
    );
  }
}
