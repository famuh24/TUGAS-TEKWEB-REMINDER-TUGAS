import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/task_widgets.dart';
import 'add_task_screen.dart';
import 'detail_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _activeFilter = 'Semua';
  final List<String> _filters = ['Semua', 'Kuliah', 'Harian', 'Proyek', 'Lainnya'];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final tasks = provider.filtered(_activeFilter);

    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'HAI, SELAMAT DATANG!',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.textMuted,
                      letterSpacing: 1.2,
                      fontFamily: 'Courier',
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary),
                      children: [
                        TextSpan(text: 'Tugas '),
                        TextSpan(
                            text: 'Hari Ini',
                            style: TextStyle(color: AppTheme.accent)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Stats ──
                  Row(
                    children: [
                      StatCard(
                        value: '${provider.totalCount}',
                        label: 'Total',
                      ),
                      const SizedBox(width: 8),
                      StatCard(
                        value: '${provider.doneCount}',
                        label: 'Selesai',
                        valueColor: AppTheme.success,
                      ),
                      const SizedBox(width: 8),
                      StatCard(
                        value: '${provider.pendingCount}',
                        label: 'Pending',
                        valueColor: AppTheme.warning,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // ── Filter chips ──
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _filters.map((f) {
                        final isActive = _activeFilter == f;
                        return GestureDetector(
                          onTap: () => setState(() => _activeFilter = f),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            margin: const EdgeInsets.only(right: 6),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 7),
                            decoration: BoxDecoration(
                              color: isActive ? AppTheme.accent : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isActive
                                    ? AppTheme.accent
                                    : AppTheme.border,
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              f,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: isActive
                                    ? Colors.white
                                    : AppTheme.textMuted,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),

            // ── Task list ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: const SectionLabel('Daftar Tugas'),
            ),
            Expanded(
              child: tasks.isEmpty
                  ? _EmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                      itemCount: tasks.length,
                      itemBuilder: (_, i) => TaskCard(
                        task: tasks[i],
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DetailTaskScreen(taskId: tasks[i].id),
                          ),
                        ),
                        onToggle: () =>
                            provider.toggleDone(tasks[i].id),
                      ),
                    ),
            ),
          ],
        ),
      ),

      // ── FAB ──
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddTaskScreen()),
        ),
        backgroundColor: AppTheme.accent,
        elevation: 8,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),

      // ── Bottom Nav ──
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface2,
          border: Border(
              top: BorderSide(color: AppTheme.border, width: 0.5)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                    icon: Icons.home_rounded, label: 'Beranda', active: true),
                _NavItem(
                  icon: Icons.edit_outlined,
                  label: 'Tambah',
                  active: false,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddTaskScreen()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  const _NavItem(
      {required this.icon,
      required this.label,
      required this.active,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
              color: active ? AppTheme.accent : AppTheme.textMuted, size: 24),
          const SizedBox(height: 4),
          Text(label,
              style: TextStyle(
                  fontSize: 10,
                  color: active ? AppTheme.accent : AppTheme.textMuted)),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment_outlined,
              size: 64, color: AppTheme.textMuted.withOpacity(0.3)),
          const SizedBox(height: 16),
          const Text(
            'Belum ada tugas di sini.',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 15),
          ),
          const SizedBox(height: 4),
          const Text(
            'Yuk tambahkan tugas baru!',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
