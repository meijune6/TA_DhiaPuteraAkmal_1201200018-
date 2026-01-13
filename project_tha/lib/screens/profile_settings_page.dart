import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/session_manager.dart';

class ProfileSettingsPage extends StatelessWidget {
  const ProfileSettingsPage({super.key});
  Future<void> _logout(BuildContext context) async {
    await SessionManager.clear();
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: Text(
          'Settings',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: FutureBuilder(
        future: Future.wait([
          SessionManager.getName(),
          SessionManager.getEmail(),
          SessionManager.getRole(),
        ]),
        builder: (context, snapshot) {
          String name = 'Konsultan';
          String email = '';
          String role = 'konsultan';

          if (snapshot.hasData) {
            final list = snapshot.data as List?;
            name = (list?[0] as String?) ?? 'Konsultan';
            email = (list?[1] as String?) ?? '';
            role = (list?[2] as String?) ?? 'konsultan';
          }
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Column(
              children: [
                // Header Profile Card
                Container(
                  padding: EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFA726),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 38,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 35,
                          backgroundImage: AssetImage('assets/boy.png'),
                        ),
                      ),
                      SizedBox(width: 18),
                      Expanded(
                        child: Text(
                          name,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 28),
                // List Pengaturan
                _SettingsTile(
                  icon: Icons.color_lens_outlined,
                  iconColor: Color(0xFF2196F3),
                  title: 'Appearance',
                  subtitle: 'Make App yours',
                  onTap: () {},
                ),
                _SettingsTile(
                  icon: Icons.fingerprint,
                  iconColor: Color(0xFFF44336),
                  title: 'Privacy',
                  subtitle: 'Lock App to improve your privacy',
                  onTap: () {},
                ),
                _SettingsTileSwitch(
                  icon: Icons.dark_mode,
                  iconColor: Color(0xFFFF7043),
                  title: 'Dark mode',
                  subtitle: 'Automatic',
                  value: false,
                  onChanged: (v) {},
                ),
                _SettingsTile(
                  icon: Icons.info_outline,
                  iconColor: Color(0xFF673AB7),
                  title: 'About',
                  subtitle: 'Learn more about App',
                  onTap: () {},
                ),
                _SettingsTile(
                  icon: Icons.feedback_outlined,
                  iconColor: Color(0xFFFFC107),
                  title: 'Send Feedback',
                  subtitle: 'Let us know how we can make App better',
                  onTap: () {},
                ),
                SizedBox(height: 28),
                Text(
                  'Account',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 10),
                _SettingsTile(
                  icon: Icons.logout,
                  iconColor: Color(0xFF757575),
                  title: 'Sign Out',
                  onTap: () => _logout(context),
                ),
                _SettingsTile(
                  icon: Icons.alternate_email,
                  iconColor: Color(0xFF757575),
                  title: 'Change email',
                  onTap: () {},
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: iconColor.withOpacity(0.12),
                child: Icon(icon, color: iconColor),
                radius: 22,
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.black26),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsTileSwitch extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _SettingsTileSwitch({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: iconColor.withOpacity(0.12),
              child: Icon(icon, color: iconColor),
              radius: 22,
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                ],
              ),
            ),
            Switch(value: value, onChanged: onChanged, activeColor: iconColor),
          ],
        ),
      ),
    );
  }
}
