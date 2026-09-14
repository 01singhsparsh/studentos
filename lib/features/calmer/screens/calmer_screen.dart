import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/glass_card.dart';

/// "The Calmer" — the stress-management module embedded in StudentOS.
class CalmerScreen extends StatelessWidget {
  const CalmerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('The Calmer')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          GlassCard(
            gradient: AppColors.calmGradient,
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your emotional state', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                      SizedBox(height: 4),
                      Text('Mostly calm today — nice work.', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
                const Icon(Icons.self_improvement_rounded, color: Colors.white, size: 32),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Emotion breakdown', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          GlassCard(
            child: SizedBox(
              height: 200,
              child: Row(
                children: [
                  Expanded(
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 3,
                        centerSpaceRadius: 36,
                        sections: [
                          PieChartSectionData(value: 40, color: AppColors.successMint, title: '', radius: 46),
                          PieChartSectionData(value: 15, color: AppColors.warningAmber, title: '', radius: 46),
                          PieChartSectionData(value: 10, color: AppColors.dangerCoral, title: '', radius: 46),
                          PieChartSectionData(value: 12, color: AppColors.primary, title: '', radius: 46),
                          PieChartSectionData(value: 23, color: AppColors.calmerTeal, title: '', radius: 46),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        _LegendDot(color: AppColors.successMint, label: 'Calmness · 40%'),
                        _LegendDot(color: AppColors.calmerTeal, label: 'Happiness · 23%'),
                        _LegendDot(color: AppColors.warningAmber, label: 'Stress · 15%'),
                        _LegendDot(color: AppColors.primary, label: 'Sadness · 12%'),
                        _LegendDot(color: AppColors.dangerCoral, label: 'Anger · 10%'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Stress detection tests', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              _TestTile(icon: Icons.keyboard_outlined, label: 'Typing speed'),
              _TestTile(icon: Icons.bolt_outlined, label: 'Reaction time'),
              _TestTile(icon: Icons.psychology_outlined, label: 'Decision making'),
              _TestTile(icon: Icons.memory_outlined, label: 'Memory challenge'),
              _TestTile(icon: Icons.grid_view_rounded, label: 'Pattern recognition'),
              _TestTile(icon: Icons.checklist_rtl_rounded, label: 'Questionnaire'),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Recommended for you', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          GlassCard(
            child: Column(
              children: const [
                _Recommendation(icon: Icons.air_rounded, label: 'Deep breathing · 3 min'),
                Divider(height: 24),
                _Recommendation(icon: Icons.self_improvement_rounded, label: 'Guided meditation · 5 min'),
                Divider(height: 24),
                _Recommendation(icon: Icons.directions_walk_rounded, label: 'Take a short walk'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class _TestTile extends StatelessWidget {
  final IconData icon;
  final String label;
  const _TestTile({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 104,
      child: GlassCard(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Icon(icon, color: AppColors.calmerTeal),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 11), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _Recommendation extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Recommendation({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(width: 14),
        Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
        const Icon(Icons.chevron_right_rounded, color: Colors.grey),
      ],
    );
  }
}
