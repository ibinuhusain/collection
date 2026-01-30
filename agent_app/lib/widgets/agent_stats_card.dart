import 'package:flutter/material.dart';
import '../services/data_sync_service.dart';

class AgentStatsCard extends StatefulWidget {
  final String userId;

  const AgentStatsCard({Key? key, required this.userId}) : super(key: key);

  @override
  _AgentStatsCardState createState() => _AgentStatsCardState();
}

class _AgentStatsCardState extends State<AgentStatsCard> {
  Map<String, dynamic>? _stats;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    try {
      final syncService = DataSyncService();
      final stats = await syncService.getAgentStats(widget.userId);
      
      setState(() {
        _stats = stats;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _loading = false;
      });
      print('Error loading stats: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItemSkeleton(),
              _buildStatItemSkeleton(),
              _buildStatItemSkeleton(),
            ],
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStatItem(
              'Tasks Completed',
              _stats?['tasks_completed']?.toString() ?? '0',
              Icons.check_circle,
              Colors.green,
            ),
            _buildStatItem(
              'Tasks Pending',
              _stats?['tasks_pending']?.toString() ?? '0',
              Icons.pending_actions,
              Colors.orange,
            ),
            _buildStatItem(
              'Performance',
              '${(_stats?['performance_score'] ?? 0).toStringAsFixed(1)}%',
              Icons.trending_up,
              Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 30),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildStatItemSkeleton() {
    return Column(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(height: 8),
        Container(
          width: 50,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        SizedBox(height: 4),
        Container(
          width: 60,
          height: 12,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}