import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; 
import 'reminders.dart';
import 'settings.dart';
import 'add_workout_screen.dart';
import 'workouts_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final Color primaryColor = const Color(0xFF6C63FF); 
  final Color scaffoldBg = const Color(0xFFF8FAFC);
  final Color unselectedGrey = const Color(0xFF94A3B8);

  final List<Widget> _pages = [
    const DashboardHome(),
    const WorkoutsScreen(),
    const RemindersScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldBg,
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: primaryColor,
          unselectedItemColor: unselectedGrey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.fitness_center_rounded), label: 'Workouts'),
            BottomNavigationBarItem(icon: Icon(Icons.alarm_rounded), label: 'Reminders'),
            BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Settings'),
          ],
        ),
      ),
    );
  }
}

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  String getGreeting() {
    var hour = DateTime.now().hour;
    if (hour < 12) return 'Morning';
    if (hour < 17) return 'Afternoon';
    return 'Evening';
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('EEEE, d MMM').format(DateTime.now());

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Good ${getGreeting()},", 
                      style: const TextStyle(fontSize: 16, color: Color(0xFF64748B))),
                    const Text("Manoj S", 
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                  ],
                ),
                Text(formattedDate, style: const TextStyle(color: Color(0xFF94A3B8))),
              ],
            ),
            const SizedBox(height: 25),

            
            Row(
              children: [
                _buildStatCard("Calories", "850 kcal", Icons.local_fire_department_rounded, Colors.orange),
                const SizedBox(width: 16),
                _buildStatCard("Finished", "12 Workouts", Icons.check_circle_rounded, Colors.green),
              ],
            ),
            const SizedBox(height: 25),

           
            const Text("Quick Actions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Row(
              children: [
              
                _buildActionButton(
                  context, 
                  "Add Workout", 
                  Icons.add_box_rounded, 
                  const Color(0xFF6C63FF),
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddWorkoutScreen(workout: {},)),
                    );
                  },
                ),
                const SizedBox(width: 16),
                _buildActionButton(
                  context, 
                  "View All", 
                  Icons.visibility_rounded, 
                  const Color(0xFF94A3B8),
                  onPressed: () {
                   
                  },
                ),
              ],
            ),
            const SizedBox(height: 30),

           
            const Text("Weekly Activity", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Container(
              height: 180,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                   BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                   ),
                ],
              ),
              child: Column(
                children: [
                  Expanded(
                    child: CustomPaint(
                      size: Size.infinite,
                      painter: ActivityCurvePainter(
                      
                        dataPoints: [0.3, 0.6, 0.4, 0.8, 0.5, 0.9, 0.7], 
                        color: const Color(0xFF6C63FF),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // X-Axis Labels
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("M", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text("T", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text("W", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text("T", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text("F", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text("S", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text("S", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),

           
            const Text("Recent Workouts", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _buildRecentWorkout("Full Body HIIT", "45 mins", Icons.bolt_rounded),
            _buildRecentWorkout("Leg Day", "60 mins", Icons.fitness_center_rounded),
            _buildRecentWorkout("Morning Yoga", "20 mins", Icons.self_improvement_rounded),
            const SizedBox(height: 100), 
          ],
        ),
      ),
    );
  }

 
  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(color: Colors.grey, fontSize: 13)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }

 
  Widget _buildActionButton(BuildContext context, String title, IconData icon, Color color, {VoidCallback? onPressed}) {
    return Expanded(
      child: ElevatedButton.icon(
        onPressed: onPressed ?? () {},
        icon: Icon(icon, size: 20),
        label: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

 
  Widget _buildRecentWorkout(String title, String duration, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFF1F5F9),
            child: Icon(icon, color: const Color(0xFF6C63FF)),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Text(duration, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.chevron_right_rounded, color: Colors.grey),
        ],
      ),
    );
  }
}


class ActivityCurvePainter extends CustomPainter {
  final List<double> dataPoints;
  final Color color;

  ActivityCurvePainter({required this.dataPoints, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (dataPoints.isEmpty) return;

    final Paint linePaint = Paint()
      ..color = color
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Paint fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [color.withOpacity(0.3), color.withOpacity(0.0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final Path path = Path();
    final double spacing = size.width / (dataPoints.length - 1);

    
    path.moveTo(0, size.height * (1 - dataPoints[0]));

  
    for (int i = 0; i < dataPoints.length - 1; i++) {
      final double x1 = i * spacing;
      final double y1 = size.height * (1 - dataPoints[i]);
      final double x2 = (i + 1) * spacing;
      final double y2 = size.height * (1 - dataPoints[i + 1]);

      final double controlX1 = x1 + (x2 - x1) / 2;
      final double controlY1 = y1;
      final double controlX2 = x1 + (x2 - x1) / 2;
      final double controlY2 = y2;

      path.cubicTo(controlX1, controlY1, controlX2, controlY2, x2, y2);
    }

 
    canvas.drawPath(path, linePaint);

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

   
    canvas.drawPath(path, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}