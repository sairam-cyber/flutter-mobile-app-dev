import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Setting'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User info card
            Card(
              color: const Color(0xff1a237e), // Dark blue color
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person),
                      ),
                      title: Text('Hello Swati', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      subtitle: Text(
                        'swati@cstech.in\n9971125588\nParent Account: NA\nCurrent Subscription: Calley Personal',
                        style: TextStyle(color: Colors.white70),
                      ),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            _buildSectionHeader('PROFILE SETTINGS'),
            const SizedBox(height: 10),
            _buildSettingsCard(
              children: [
                _buildSettingsItem(icon: Icons.language, text: 'App Language', onTap: (){}),
                const Divider(height: 1),
                _buildSettingsItem(icon: Icons.lock_outline, text: 'Change Password', onTap: (){}),
              ]
            ),
            
            const SizedBox(height: 20),
            _buildSectionHeader('CALLING LISTS'),
            const SizedBox(height: 10),
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Select Calling List', style: TextStyle(fontSize: 16)),
                          ElevatedButton.icon(
                            onPressed: (){}, 
                            icon: const Icon(Icons.refresh), 
                            label: const Text('Refresh'),
                            style: ElevatedButton.styleFrom(
                               foregroundColor: Colors.white, 
                               backgroundColor: Colors.blue
                            ),
                          )
                        ],
                      ),
                       const Divider(height: 20),
                      _buildSettingsItem(text: 'Test List', isCallingList: true, onTap: (){}),
                    ],
                  ),
                ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
    );
  }
  
  Widget _buildSettingsCard({required List<Widget> children}){
     return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.zero,
      child: Column(children: children),
    );
  }

  Widget _buildSettingsItem({IconData? icon, required String text, bool isCallingList = false, VoidCallback? onTap}) {
    return ListTile(
      leading: isCallingList ? null : Icon(icon, color: Colors.grey[600]),
      title: Text(text),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}