import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';
import '../models/user.dart';
import '../services/data_sync_service.dart';
import '../widgets/agent_stats_card.dart';
import '../widgets/task_list_widget.dart';

class DashboardScreen extends StatefulWidget {
  final User user;

  const DashboardScreen({Key? key, required this.user}) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late DataSyncService _syncService;
  bool _isOnline = true;
  Timer? _syncTimer;

  @override
  void initState() {
    super.initState();
    _syncService = DataSyncService();
    
    // Start periodic sync every 5 minutes
    _syncTimer = Timer.periodic(Duration(minutes: 5), (timer) {
      _syncDataToServer();
    });
    
    // Check initial connectivity
    _checkConnectivity();
    
    // Start real-time sync when online
    _startRealTimeSync();
  }

  @override
  void dispose() {
    _syncTimer?.cancel();
    super.dispose();
  }

  Future<void> _checkConnectivity() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    setState(() {
      _isOnline = connectivityResult != ConnectivityResult.none;
    });
  }

  Future<void> _syncDataToServer() async {
    if (_isOnline) {
      await _syncService.syncAgentData(widget.user.id);
    }
  }

  void _startRealTimeSync() {
    // Listen for connectivity changes
    Connectivity().onConnectivityChanged.listen((result) {
      setState(() {
        _isOnline = result != ConnectivityResult.none;
      });
      
      if (_isOnline) {
        // Sync immediately when connection is restored
        _syncDataToServer();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Agent Dashboard'),
        backgroundColor: Color(0xFF6200EE), // Match your website color
        actions: [
          IconButton(
            icon: Icon(_isOnline ? Icons.wifi : Icons.wifi_off),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            onSelected: (String choice) {
              if (choice == 'logout') {
                _logout();
              }
            },
            itemBuilder: (BuildContext context) {
              return {'Logout'}.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice.toLowerCase(),
                  child: Text(choice),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _syncDataToServer(),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome section
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF6200EE), Color(0xFF3700B3)],
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome,',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        widget.user.name,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        widget.user.email,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: 20),
                
                // Stats cards
                AgentStatsCard(userId: widget.user.id),
                
                SizedBox(height: 20),
                
                // Recent tasks
                TaskListWidget(userId: widget.user.id),
                
                SizedBox(height: 20),
                
                // Sync status
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: Row(
                      children: [
                        Icon(
                          _isOnline ? Icons.sync : Icons.sync_disabled,
                          color: _isOnline ? Colors.green : Colors.orange,
                        ),
                        SizedBox(width: 10),
                        Text(
                          _isOnline 
                            ? 'Connected - Auto-syncing every 5 min' 
                            : 'Offline - Changes saved locally',
                          style: TextStyle(
                            color: _isOnline ? Colors.green : Colors.orange,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _logout() async {
    // Clear local data
    await _syncService.clearLocalData();
    
    // Navigate back to login
    Navigator.of(context).popUntil((route) => route.isFirst);
  }
}