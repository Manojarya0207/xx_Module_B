import 'package:flutter/material.dart';
import '../main.dart'; 

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
   
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, themeMode, _) {
        final isDark = themeMode == ThemeMode.dark;
        final Color primaryColor = const Color(0xFF6C63FF);

        return Scaffold(
          
          backgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
          appBar: AppBar(
            title: const Text(
              'Settings',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: isDark ? Colors.white : const Color(0xFF1E293B),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionHeader('Appearance'),
                _buildSettingsGroup(
                  isDark: isDark,
                  children: [
                    ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.amber.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.dark_mode_outlined, color: Colors.amber),
                      ),
                      title: const Text('Dark Mode', style: TextStyle(fontWeight: FontWeight.w500)),
                      subtitle: Text(isDark ? "Easier on the eyes" : "Bright and clear"),
                      trailing: Switch.adaptive(
                        activeColor: primaryColor,
                        value: isDark,
                        onChanged: (value) {
                         
                          themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                _buildSectionHeader('Data Management'),
                _buildSettingsGroup(
                  isDark: isDark,
                  children: [
                    _buildTappableItem(
                      icon: Icons.backup_outlined,
                      iconColor: Colors.blue,
                      title: 'Backup Data',
                      isDark: isDark,
                      onTap: () => _showSnackBar(context, 'Backup coming soon'),
                    ),
                    const Divider(height: 1, indent: 55),
                    _buildTappableItem(
                      icon: Icons.restore_outlined,
                      iconColor: Colors.green,
                      title: 'Restore Data',
                      isDark: isDark,
                      onTap: () => _showSnackBar(context, 'Restore coming soon'),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                _buildSectionHeader('Information'),
                _buildSettingsGroup(
                  isDark: isDark,
                  children: [
                    _buildTappableItem(
                      icon: Icons.info_outline,
                      iconColor: primaryColor,
                      title: 'About FitLife Mini',
                      isDark: isDark,
                      onTap: () => _showAboutApp(context),
                    ),
                    const Divider(height: 1, indent: 55),
                    _buildTappableItem(
                      icon: Icons.policy_outlined,
                      iconColor: Colors.grey,
                      title: 'Privacy Policy',
                      isDark: isDark,
                      onTap: () => _showSnackBar(context, 'Privacy Policy coming soon'),
                    ),
                  ],
                ),
                
                const SizedBox(height: 40),
                Center(
                  child: Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: isDark ? Colors.grey[500] : Colors.grey.withOpacity(0.6),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Color(0xFF64748B),
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsGroup({required List<Widget> children, required bool isDark}) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildTappableItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
      onTap: onTap,
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showAboutApp(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'FitLife Mini',
      applicationVersion: 'Version 1.0.0',
      applicationIcon: Container(
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          color: Color(0xFF6C63FF),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.fitness_center, color: Colors.white),
      ),
      children: const [
        SizedBox(height: 12),
        Text(
          'FitLife Mini is a lightweight fitness tracking app designed to help you log workouts and stay on track with your goals.',
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }
}