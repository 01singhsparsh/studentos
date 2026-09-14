import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/glass_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
          children: [
            _Header(),
            const SizedBox(height: 20),
            _StatsGrid(),
            const SizedBox(height: 24),
            const Text('Quick actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            _QuickActions(),
            const SizedBox(height: 24),
            const Text('Due soon', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            _DeadlinePreview(
              title: 'Data Structures Assignment',
              subtitle: 'Due in 2 days',
              priority: 'High',
            ),
            const SizedBox(height: 10),
            _DeadlinePreview(
              title: 'Physics Lab Report',
              subtitle: 'Due in 5 days',
              priority: 'Medium',
            ),
          ],
        ),
      ),
      bottomNavigationBar: const _BottomNav(),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(radius: 26, backgroundColor: AppColors.primary, child: Text('R', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Good morning, Riya 👋', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              Text('Friday, July 24 · 6-day streak 🔥', style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ),
        IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
      ],
    );
  }
}

class _StatsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final stats = [
      ('Today\'s tasks', '4', Icons.check_circle_outline_rounded, AppColors.primary),
      ('Study hours', '3.5h', Icons.timer_outlined, AppColors.calmerTeal),
      ('Mood level', 'Calm', Icons.emoji_emotions_outlined, AppColors.successMint),
      ('Stress level', 'Low', Icons.spa_outlined, AppColors.warningAmber),
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: stats.map((s) {
        return GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(s.$3, color: s.$4),
              const Spacer(),
              Text(s.$2, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              Text(s.$1, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _QuickActions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final actions = [
      ('Assignment', Icons.assignment_outlined),
      ('Exam', Icons.school_outlined),
      ('Reminder', Icons.alarm_outlined),
      ('Focus', Icons.center_focus_strong_outlined),
    ];
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: actions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) => SizedBox(
          width: 96,
          child: GlassCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(actions[i].$2, color: AppColors.primary),
                const SizedBox(height: 8),
                Text(actions[i].$1, style: const TextStyle(fontSize: 11), textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DeadlinePreview extends StatelessWidget {
  final String title, subtitle, priority;
  const _DeadlinePreview({required this.title, required this.subtitle, required this.priority});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          CircularPercentIndicator(
            radius: 24,
            lineWidth: 5,
            percent: 0.6,
            progressColor: AppColors.primary,
            backgroundColor: Colors.grey.withOpacity(0.15),
            circularStrokeCap: CircularStrokeCap.round,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          PriorityChip(label: priority),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav();
  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.event_note_outlined), label: 'Deadlines'),
        NavigationDestination(icon: Icon(Icons.calendar_today_outlined), label: 'Calendar'),
        NavigationDestination(icon: Icon(Icons.spa_outlined), label: 'Calmer'),
        NavigationDestination(icon: Icon(Icons.person_outline_rounded), label: 'Profile'),
      ],
    );
  }
}
