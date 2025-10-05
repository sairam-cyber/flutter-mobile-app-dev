import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../screens/login_screen.dart';
import '../screens/settings_screen.dart'; // Import settings screen

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the provider to get user data
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: Text("${authProvider.userName ?? 'User'} • Personal"),
            accountEmail: Text(authProvider.userEmail ?? 'No email'),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 40, color: Colors.blue),
            ),
            decoration: const BoxDecoration(
              color: Colors.blue,
            ),
            otherAccountsPictures: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.headset_mic, color: Colors.white)
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications, color: Colors.white)
              ),
            ],
          ),
          _createDrawerItem(
            icon: Icons.rocket_launch_outlined, 
            text: 'Getting Started', 
            onTap: () {}
          ),
          _createDrawerItem(
            icon: Icons.sync_outlined, 
            text: 'Sync Data', 
            onTap: () {}
          ),
          _createDrawerItem(
            icon: Icons.games_outlined, 
            text: 'Gamification', 
            onTap: () {}
          ),
          _createDrawerItem(
            icon: Icons.send_outlined, 
            text: 'Send Logs', 
            onTap: () {}
          ),
          _createDrawerItem(
            icon: Icons.settings_outlined,
            text: 'Settings',
            onTap: () {
              Navigator.of(context).pop(); // Close drawer
              Navigator.of(context).push(
                MaterialPageRoute(builder: (ctx) => const SettingsScreen()),
              );
            },
          ),
          _createDrawerItem(
            icon: Icons.help_outline, 
            text: 'Help?', 
            onTap: () {}
          ),
          _createDrawerItem(
            icon: Icons.cancel_schedule_send_outlined, 
            text: 'Cancel Subscription', 
            onTap: () {}
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.only(left: 16.0, top: 10, bottom: 10),
            child: Text("App Info", style: TextStyle(color: Colors.grey)),
          ),
          _createDrawerItem(
            icon: Icons.info_outline, 
            text: 'About Us', 
            onTap: () {}
          ),
          _createDrawerItem(
            icon: Icons.privacy_tip_outlined, 
            text: 'Privacy Policy', 
            onTap: () {}
          ),
          _createDrawerItem(
            icon: Icons.numbers_outlined, 
            text: 'Version 1.01.52', 
            onTap: () {}
          ),
          _createDrawerItem(
            icon: Icons.share_outlined, 
            text: 'Share App', 
            onTap: () {}
          ),
          _createDrawerItem(
            icon: Icons.logout,
            text: 'Logout',
            onTap: () {
              Navigator.of(context).pop();
              authProvider.logout();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (Route<dynamic> route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _createDrawerItem({required IconData icon, required String text, GestureTapCallback? onTap}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(text),
      onTap: onTap,
    );
  }
}