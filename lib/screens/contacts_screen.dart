import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../api/api_service.dart';
import '../providers/auth_provider.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final ApiService _apiService = ApiService();
  Future<List<dynamic>>? _contactsFuture;

  @override
  void initState() {
    super.initState();
    // Start fetching contacts when the screen is first loaded
    _contactsFuture = _fetchContacts();
  }

  // Fetches the user's lists and then the details of the first list
  Future<List<dynamic>> _fetchContacts() async {
    final userId = Provider.of<AuthProvider>(context, listen: false).userId;
    if (userId == null) {
      throw Exception("User not logged in");
    }

    // First, get all the lists to find the ID of the first one
    final lists = await _apiService.getLists(userId);
    if (lists.isEmpty) {
      return []; // Return an empty list if there are no calling lists
    }

    // Then, use the ID of the first list to get its detailed contacts
    final firstListId = lists.first['id'];
    final listDetails = await _apiService.getListDetails(firstListId);
    
    // The contacts are nested under the 'customers' key
    return listDetails['customers'] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: FutureBuilder<List<dynamic>>(
        future: _contactsFuture,
        builder: (context, snapshot) {
          // --- Loading State ---
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } 
          // --- Error State ---
          else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } 
          // --- Empty State ---
          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No contacts found.'));
          } 
          // --- Success State ---
          else {
            final contacts = snapshot.data!;
            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  floating: true,
                  pinned: true,
                  snap: false,
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  elevation: 0.5,
                  flexibleSpace: FlexibleSpaceBar(
                    titlePadding: const EdgeInsets.symmetric(horizontal: 16.0),
                    title: Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search contacts...',
                          prefixIcon: const Icon(Icons.search, color: Colors.grey),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: EdgeInsets.zero,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30.0),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  toolbarHeight: 80,
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final contact = contacts[index];
                      final contactName = contact['name'] ?? 'No Name';
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          leading: CircleAvatar(
                            backgroundColor: Colors.blue.shade100,
                            child: Text(
                              contactName.isNotEmpty ? contactName[0] : '?',
                              style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                            ),
                          ),
                          title: Text(contactName, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text(contact['mobile'] ?? 'No number'),
                          trailing: const Icon(Icons.phone_outlined, color: Colors.green),
                          onTap: () {},
                        ),
                      );
                    },
                    childCount: contacts.length,
                  ),
                ),
              ],
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action to add a new contact
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}