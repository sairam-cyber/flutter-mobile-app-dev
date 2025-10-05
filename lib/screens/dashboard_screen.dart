import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Imports for the new screens ---
import 'contacts_screen.dart';
import 'calls_screen.dart';
import 'schedule_screen.dart';
// -----------------------------------------

import '../providers/auth_provider.dart';
import '../api/api_service.dart';
import '../widgets/my_drawer.dart';
import 'placeholder_screen.dart';

// This is the main screen that holds the bottom navigation and overall structure
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0; // Default to Home

  static const List<Widget> _widgetOptions = <Widget>[
    DashboardContent(), // Index 0: Home
    ContactsScreen(), // Index 1: Contacts
    PlaceholderScreen(title: 'Calling...'), // Index 2: Action Button
    CallsScreen(), // Index 3: Calls
    ScheduleScreen(), // Index 4: Schedule
  ];

  void _onItemTapped(int index) {
    if (index == 2) {
      // Handle the "Start Calling Now" logic here
      print("Play button tapped!");
      return;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.white,
        elevation: 1,
        actions: [
          IconButton(
              onPressed: () {}, icon: const Icon(Icons.headset_mic_outlined)),
          IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_outlined)),
        ],
      ),
      drawer: const MyDrawer(),
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_pin_rounded), label: 'Contacts'),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle, size: 40), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Calls'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: 'Schedule'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}

// This widget handles fetching data and building the main dashboard content
class DashboardContent extends StatefulWidget {
  const DashboardContent({super.key});

  @override
  State<DashboardContent> createState() => _DashboardContentState();
}

class _DashboardContentState extends State<DashboardContent> {
  late Future<List<dynamic>> _callLists;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    // Get the dynamic userId from the AuthProvider
    final userId = Provider.of<AuthProvider>(context, listen: false).userId;
    if (userId != null) {
      _callLists = _apiService.getLists(userId);
    } else {
      // Handle case where user ID is null
      _callLists = Future.value([]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: _callLists,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData) {
          return _buildEmptyDashboard();
        } else {
          // --- FIX APPLIED HERE ---
          // If the API returns no lists, we show a sample dashboard for demonstration.
          // In a real app, you would normally show _buildEmptyDashboard().
          if (snapshot.data!.isEmpty) {
            final sampleData = [
              {
                "id": "sample_id",
                "name": "Sample List (Demo)",
                "total": 75,
                "pending": 40,
                "done": 25,
                "scheduled": 10,
              }
            ];
            // Display a message bar at the top to inform the user
            return Column(
              children: [
                Material(
                  elevation: 1,
                  child: Container(
                    color: Colors.amber.shade100,
                    width: double.infinity,
                    padding: const EdgeInsets.all(12.0),
                    child: const Text(
                      "Showing a sample list. Your account currently has no calling lists.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black87),
                    ),
                  ),
                ),
                Expanded(child: _buildDataDashboard(sampleData)),
              ],
            );
          }
          // If there is real data from the API, build the dashboard with it.
          return _buildDataDashboard(snapshot.data!);
          // --- END OF FIX ---
        }
      },
    );
  }

  // This widget builds the UI for when there are no calling lists
  Widget _buildEmptyDashboard() {
    final userName =
        Provider.of<AuthProvider>(context, listen: false).userName ?? 'User';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Card(
            color: Colors.blue,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.blue),
              ),
              title: Text('Hello $userName',
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: const Text('Welcome to Calley!',
                  style: TextStyle(color: Colors.white70)),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const Text(
                    'LOAD NUMBER TO CALL',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Visit https://app.getcalley.com to upload numbers that you wish to call using Calley Mobile App.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Start Calling Now',
                style: TextStyle(color: Colors.white, fontSize: 18)),
          ),
        ],
      ),
    );
  }

  // This widget builds the UI with the circular chart and stats
  Widget _buildDataDashboard(List<dynamic> lists) {
    var firstList = lists.isNotEmpty ? lists[0] : {};
    String listName = firstList['name'] ?? 'Test List';
    int totalCalls = firstList['total'] ?? 0;
    int pendingCalls = firstList['pending'] ?? 0;
    int doneCalls = firstList['done'] ?? 0;
    int scheduledCalls = firstList['scheduled'] ?? 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(listName,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('$totalCalls CALLS'),
              trailing: const CircleAvatar(
                backgroundColor: Colors.blue,
                child: Text('S', style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
          const SizedBox(height: 30),
          _buildPieChart(pendingCalls, doneCalls, scheduledCalls),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatCard('Pending', pendingCalls, Colors.orange),
              _buildStatCard('Done', doneCalls, Colors.green),
              _buildStatCard('Schedule', scheduledCalls, Colors.purple),
            ],
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Start Calling Now',
                style: TextStyle(color: Colors.white, fontSize: 18)),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          Text('$count',
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
          const Text('Calls'),
        ],
      ),
    );
  }

  Widget _buildPieChart(int pending, int done, int scheduled) {
    final total = pending + done + scheduled;
    if (total == 0) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text("No call data to display")),
      );
    }

    return SizedBox(
      height: 200,
      child: PieChart(
        PieChartData(
          sectionsSpace: 2,
          centerSpaceRadius: 70,
          startDegreeOffset: -90,
          sections: [
            PieChartSectionData(
              color: Colors.green,
              value: done.toDouble(),
              title: '${((done / total) * 100).toStringAsFixed(0)}%',
              radius: 50,
              titleStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            PieChartSectionData(
              color: Colors.orange,
              value: pending.toDouble(),
              title: '${((pending / total) * 100).toStringAsFixed(0)}%',
              radius: 50,
              titleStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            PieChartSectionData(
              color: Colors.purple,
              value: scheduled.toDouble(),
              title: '${((scheduled / total) * 100).toStringAsFixed(0)}%',
              radius: 50,
              titleStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}