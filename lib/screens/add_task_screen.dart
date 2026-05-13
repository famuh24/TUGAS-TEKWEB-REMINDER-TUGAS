import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../models/task_provider.dart';
import '../theme/app_theme.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _namaCtrl = TextEditingController();
  final _deskripsiCtrl = TextEditingController();
  final _matkulCtrl = TextEditingController();
  String _kategori = 'Kuliah';
  String _prioritas = 'Sedang';
  DateTime? _tanggal;

  final List<String> _categories = ['Kuliah', 'Harian', 'Proyek', 'Lainnya'];
  final List<String> _priorities = ['Tinggi', 'Sedang', 'Rendah'];

  @override
  void dispose() {
    _namaCtrl.dispose();
    _deskripsiCtrl.dispose();
    _matkulCtrl.dispose();
    super.dispose();
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppTheme.accent,
            onPrimary: Colors.white,
            surface: AppTheme.surface,
            onSurface: AppTheme.textPrimary,
          ),
          dialogBackgroundColor: AppTheme.surface2,
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _tanggal = picked);
  }

  void _submit() {
    if (_namaCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Nama tugas tidak boleh kosong!'),
          backgroundColor: AppTheme.danger,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    final provider = context.read<TaskProvider>();
    provider.addTask(Task(
      id: provider.nextId,
      nama: _namaCtrl.text.trim(),
      deskripsi: _deskripsiCtrl.text.trim(),
      kategori: _kategori,
      matkul: _matkulCtrl.text.trim(),
      tanggal: _tanggal,
      prioritas: _prioritas,
      done: false,
      createdAt: DateTime.now(),
    ));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final months = [
      'Jan','Feb','Mar','Apr','Mei','Jun',
      'Jul','Agu','Sep','Okt','Nov','Des'
    ];

    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: AppTheme.bg,
        leading: IconButton(
          icon: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppTheme.surface2,
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.border, width: 0.5),
            ),
            child: const Icon(Icons.arrow_back_ios_new,
                size: 14, color: AppTheme.textPrimary),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Tambah Tugas'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Nama Tugas ──
            _FormLabel('Nama Tugas *'),
            TextField(
              controller: _namaCtrl,
              style:
                  const TextStyle(color: AppTheme.textPrimary, fontSize: 14),
              decoration:
                  const InputDecoration(hintText: 'Contoh: Kerjakan tugas matematika...'),
            ),
            const SizedBox(height: 16),

            // ── Deskripsi ──
            _FormLabel('Deskripsi'),
            TextField(
              controller: _deskripsiCtrl,
              maxLines: 3,
              style:
                  const TextStyle(color: AppTheme.textPrimary, fontSize: 14),
              decoration:
                  const InputDecoration(hintText: 'Detail tambahan tentang tugas ini...'),
            ),
            const SizedBox(height: 16),

            // ── Kategori ──
            _FormLabel('Kategori'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppTheme.surface2,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.border, width: 0.5),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _kategori,
                  dropdownColor: AppTheme.surface2,
                  style: const TextStyle(
                      color: AppTheme.textPrimary, fontSize: 14),
                  icon: const Icon(Icons.keyboard_arrow_down,
                      color: AppTheme.textMuted),
                  onChanged: (v) => setState(() => _kategori = v!),
                  items: _categories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Mata Kuliah ──
            _FormLabel('Mata Kuliah / Sumber'),
            TextField(
              controller: _matkulCtrl,
              style:
                  const TextStyle(color: AppTheme.textPrimary, fontSize: 14),
              decoration: const InputDecoration(
                  hintText: 'Contoh: Algoritma & Pemrograman...'),
            ),
            const SizedBox(height: 16),

            // ── Tanggal ──
            _FormLabel('Tenggat Waktu'),
            GestureDetector(
              onTap: _pickDate,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppTheme.surface2,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.border, width: 0.5),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined,
                        size: 16, color: AppTheme.textMuted),
                    const SizedBox(width: 10),
                    Text(
                      _tanggal != null
                          ? '${_tanggal!.day} ${months[_tanggal!.month - 1]} ${_tanggal!.year}'
                          : 'Pilih tanggal...',
                      style: TextStyle(
                          fontSize: 14,
                          color: _tanggal != null
                              ? AppTheme.textPrimary
                              : AppTheme.textMuted),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Prioritas ──
            _FormLabel('Prioritas'),
            Row(
              children: _priorities.map((p) {
                final isSelected = _prioritas == p;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _prioritas = p),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: EdgeInsets.only(
                          right: p != 'Rendah' ? 8 : 0),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppTheme.priorityBg(p)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected
                              ? AppTheme.priorityColor(p)
                              : AppTheme.border,
                          width: isSelected ? 1.5 : 0.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            p == 'Tinggi'
                                ? '🔴'
                                : p == 'Sedang'
                                    ? '🟡'
                                    : '🟢',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            p,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? AppTheme.priorityColor(p)
                                  : AppTheme.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 28),

            // ── Submit ──
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 8,
                  shadowColor: AppTheme.accent.withOpacity(0.4),
                ),
                child: const Text(
                  'Simpan Tugas',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormLabel extends StatelessWidget {
  final String text;
  const _FormLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 10,
          color: AppTheme.textMuted,
          letterSpacing: 0.8,
          fontFamily: 'Courier',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
