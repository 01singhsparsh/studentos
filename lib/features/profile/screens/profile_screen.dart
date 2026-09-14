import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/glass_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Column(
              children: [
                const CircleAvatar(radius: 44, backgroundColor: AppColors.primary, child: Text('R', style: TextStyle(fontSize: 28, color: Colors.white))),
                const SizedBox(height: 12),
                const Text('Riya Sharma', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                const Text('B.Tech CSE · Semester 5 · IIT Delhi', style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _StatBox(label: 'Streak', value: '6 days')),
              const SizedBox(width: 12),
              Expanded(child: _StatBox(label: 'Tasks done', value: '128')),
              const SizedBox(width: 12),
              Expanded(child: _StatBox(label: 'XP', value: '2,340')),
            ],
          ),
          const SizedBox(height: 24),
          _SettingsTile(icon: Icons.dark_mode_outlined, label: 'Dark mode', trailing: Switch(value: false, onChanged: (_) {})),
          _SettingsTile(icon: Icons.notifications_outlined, label: 'Notifications'),
          _SettingsTile(icon: Icons.emoji_events_outlined, label: 'Achievements & badges'),
          _SettingsTile(icon: Icons.insights_outlined, label: 'Study analytics'),
          _SettingsTile(icon: Icons.cloud_outlined, label: 'Backup & cloud sync'),
          _SettingsTile(icon: Icons.privacy_tip_outlined, label: 'Privacy & security'),
          _SettingsTile(icon: Icons.logout_rounded, label: 'Log out'),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label, value;
  const _StatBox({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget? trailing;
  const _SettingsTile({required this.icon, required this.label, this.trailing});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        radius: 18,
        child: Row(
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 14),
            Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
            trailing ?? const Icon(Icons.chevron_right_rounded, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
