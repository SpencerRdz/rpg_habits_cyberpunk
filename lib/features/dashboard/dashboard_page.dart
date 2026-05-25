// ignore_for_file: prefer_const_constructors, curly_braces_in_flow_control_structures

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/ui/cyberpunk_card.dart';
import '../habits/application/habit_state.dart';
import '../habits/habits_providers.dart';
import '../habits/presentation/habit_tile.dart';
import 'dashboard_providers.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitsState = ref.watch(habitNotifierProvider);
    final dashboard = ref.watch(dashboardStatsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cyberpunk RPG Habits'),
        centerTitle: false,
        elevation: 0,
      ),
      backgroundColor: AppTheme.backgroundColor,
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(habitNotifierProvider.notifier).loadHabits();
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics()),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildStatusPanel(dashboard),
                  const SizedBox(height: 18),
                  _buildProgressChart(dashboard),
                  const SizedBox(height: 18),
                  _buildMetricsPanel(dashboard),
                  const SizedBox(height: 18),
                  const Text(
                    'Hábitos activos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                ]),
              ),
            ),
            if (habitsState.status == HabitStatus.loading)
              SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      CircularProgressIndicator(color: Colors.cyanAccent),
                      SizedBox(height: 12),
                      Text('Cargando hábitos...',
                          style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              )
            else if (habitsState.status == HabitStatus.failure)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: Text(
                      habitsState.errorMessage ??
                          'No se pudo cargar los hábitos',
                      style: const TextStyle(
                          color: Colors.redAccent, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final habit = habitsState.habits[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: HabitTile(
                          habit: habit,
                          onToggle: () {
                            ref
                                .read(habitNotifierProvider.notifier)
                                .toggleComplete(habit);
                          },
                        ),
                      );
                    },
                    childCount: habitsState.habits.length,
                  ),
                ),
              ),
            const SliverPadding(padding: EdgeInsets.only(bottom: 22)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.cyanAccent,
        onPressed: () async {
          await ref.read(habitNotifierProvider.notifier).loadHabits();
        },
        child: const Icon(Icons.refresh, color: Colors.black),
      ),
    );
  }

  Widget _buildStatusPanel(DashboardStats dashboard) {
    return CyberpunkCard(
      title: 'Estado del Operador',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nivel ${dashboard.currentLevel}',
            style: const TextStyle(
                fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            '${dashboard.totalXp} XP acumulada',
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: LinearProgressIndicator(
              value: dashboard.levelProgress,
              minHeight: 18,
              backgroundColor: Colors.white12,
              valueColor: const AlwaysStoppedAnimation(Colors.cyanAccent),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Progreso al siguiente nivel: ${(dashboard.levelProgress * 100).toStringAsFixed(0)}%',
            style: const TextStyle(color: Colors.white54, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressChart(DashboardStats dashboard) {
    final values = [
      dashboard.strengthXp,
      dashboard.mindXp,
      dashboard.spiritualityXp,
      dashboard.productivityXp,
    ];
    final colors = [
      const Color(0xFF4ECAFF),
      const Color(0xFF9B6BFF),
      const Color(0xFF22FFF9),
      const Color(0xFFFF6B72),
    ];
    final labels = ['Fuerza', 'Mente', 'Alma', 'Prod'];

    return CyberpunkCard(
      title: 'Atributos RPG',
      child: SizedBox(
        height: 210,
        child: BarChart(
          BarChartData(
            barGroups: List.generate(values.length, (index) {
              return BarChartGroupData(
                x: index,
                barRods: [
                  BarChartRodData(
                    toY: values[index].toDouble().clamp(8, 200),
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(8)),
                    width: 22,
                    color: colors[index],
                  ),
                ],
              );
            }),
            titlesData: FlTitlesData(
              topTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              leftTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    final index = value.toInt();
                    if (index < 0 || index >= labels.length) {
                      return const SizedBox.shrink();
                    }
                    return SideTitleWidget(
                      axisSide: meta.axisSide,
                      child: Text(
                        labels[index],
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            gridData: FlGridData(show: false),
            borderData: FlBorderData(show: false),
            barTouchData: BarTouchData(enabled: false),
          ),
        ),
      ),
    );
  }

  Widget _buildMetricsPanel(DashboardStats dashboard) {
    return CyberpunkCard(
      title: 'Métricas del Cybermago',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildMetric('Tareas', dashboard.totalHabits.toString()),
          _buildMetric('Completas', dashboard.completedHabits.toString()),
          _buildMetric('Pendientes', dashboard.pendingHabits.toString()),
        ],
      ),
    );
  }

  Widget _buildMetric(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 6),
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold)),
      ],
    );
  }
}
