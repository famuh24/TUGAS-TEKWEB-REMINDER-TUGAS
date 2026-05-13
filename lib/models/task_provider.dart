import 'package:flutter/foundation.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [
    Task(
      id: 1,
      nama: 'Tugas UML – Use Case Diagram',
      deskripsi:
          'Buat diagram use case untuk sistem perpustakaan digital. Pastikan mencakup aktor mahasiswa, pustakawan, dan admin.',
      kategori: 'Kuliah',
      matkul: 'Rekayasa Perangkat Lunak',
      tanggal: DateTime(2026, 5, 20),
      prioritas: 'Tinggi',
      done: false,
      createdAt: DateTime(2026, 5, 13),
    ),
    Task(
      id: 2,
      nama: 'Baca Materi AI & Machine Learning',
      deskripsi:
          'Chapter 5–7 tentang supervised learning, decision tree, dan neural network.',
      kategori: 'Kuliah',
      matkul: 'Kecerdasan Buatan',
      tanggal: DateTime(2026, 5, 15),
      prioritas: 'Sedang',
      done: false,
      createdAt: DateTime(2026, 5, 13),
    ),
    Task(
      id: 3,
      nama: 'Beli Bahan Makanan Mingguan',
      deskripsi: 'Beli beras, sayur, telur, dan kebutuhan dapur lainnya.',
      kategori: 'Harian',
      matkul: '',
      tanggal: DateTime(2026, 5, 14),
      prioritas: 'Rendah',
      done: true,
      createdAt: DateTime(2026, 5, 12),
    ),
    Task(
      id: 4,
      nama: 'Review PR Teman Kelompok',
      deskripsi: 'Review kode yang dikirim Ardi untuk fitur autentikasi.',
      kategori: 'Proyek',
      matkul: 'Proyek Akhir',
      tanggal: DateTime(2026, 5, 16),
      prioritas: 'Sedang',
      done: false,
      createdAt: DateTime(2026, 5, 12),
    ),
  ];

  int _nextId = 5;

  List<Task> get tasks => List.unmodifiable(_tasks);

  List<Task> filtered(String filter) {
    if (filter == 'Semua') return _tasks;
    return _tasks.where((t) => t.kategori == filter).toList();
  }

  int get totalCount => _tasks.length;
  int get doneCount => _tasks.where((t) => t.done).length;
  int get pendingCount => _tasks.where((t) => !t.done).length;

  void addTask(Task task) {
    _tasks.insert(0, task);
    notifyListeners();
  }

  void toggleDone(int id) {
    final t = _tasks.firstWhere((t) => t.id == id);
    t.done = !t.done;
    notifyListeners();
  }

  void deleteTask(int id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  int get nextId => _nextId++;
}
