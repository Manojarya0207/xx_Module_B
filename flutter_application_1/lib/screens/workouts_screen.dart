import 'package:flutter/material.dart';
import '../db/database.dart';
import 'add_workout_screen.dart';

class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  List allWorkouts = [];
  List filteredWorkouts = [];
  String searchQuery = "";
  String selectedFilter = "All";

  final Color primaryColor = const Color(0xFF6C63FF);

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    final data = await AppDatabase.getWorkouts();
    setState(() {
      allWorkouts = data;
      _applyFilterAndSearch();
    });
  }

  void _applyFilterAndSearch() {
    setState(() {
      filteredWorkouts = allWorkouts.where((workout) {
        final matchesSearch = workout['title']
            .toString()
            .toLowerCase()
            .contains(searchQuery.toLowerCase());

        final matchesFilter =
            selectedFilter == "All" || workout['type'] == selectedFilter;

        return matchesSearch && matchesFilter;
      }).toList();
    });
  }

  // Handle Delete Action
  void _deleteWorkout(int id) async {
    await AppDatabase.deleteWorkout(id);
    load(); 
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Workout deleted successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Workouts',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E293B),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddWorkoutScreen(workout: {}),
            ),
          );
          load();
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
         
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (value) {
                      searchQuery = value;
                      _applyFilterAndSearch();
                    },
                    decoration: InputDecoration(
                      hintText: "Search workouts...",
                      prefixIcon: const Icon(Icons.search, size: 20),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: PopupMenuButton<String>(
                    icon: Icon(Icons.tune_rounded, color: primaryColor),
                    onSelected: (value) {
                      selectedFilter = value;
                      _applyFilterAndSearch();
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(value: "All", child: Text("All Types")),
                      const PopupMenuItem(value: "Cardio", child: Text("Cardio")),
                      const PopupMenuItem(value: "Strength", child: Text("Strength")),
                      const PopupMenuItem(value: "Yoga", child: Text("Yoga")),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredWorkouts.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredWorkouts.length,
                    itemBuilder: (_, i) => _buildWorkoutCard(filteredWorkouts[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.fitness_center_outlined, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text(
            'No workouts yet. Tap + to add.',
            style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutCard(Map<String, dynamic> workout) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                workout['title'],
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              Row(
                children: [
                  Text(
                    workout['date'] ?? 'Today',
                    style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
                  ),
                 
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, size: 20, color: Color(0xFF64748B)),
                    padding: EdgeInsets.zero,
                    onSelected: (value) async {
                      if (value == 'edit') {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AddWorkoutScreen(workout: workout),
                          ),
                        );
                        load();
                      } else if (value == 'delete') {
                        _deleteWorkout(workout['id']);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 18),
                            SizedBox(width: 8),
                            Text('Edit'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete, size: 18, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Delete', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildBadge(workout['type'] ?? 'Other', Colors.orange),
              const SizedBox(width: 8),
              _buildInfoItem(Icons.timer_outlined, '${workout['duration']} min'),
              const SizedBox(width: 8),
              _buildInfoItem(Icons.local_fire_department_rounded, '${workout['calories']} kcal'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 14, color: const Color(0xFF64748B)),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: Color(0xFF64748B), fontSize: 13)),
      ],
    );
  }
}