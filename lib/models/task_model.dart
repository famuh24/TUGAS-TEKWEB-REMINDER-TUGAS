class Task {
  final int id;
  String nama;
  String deskripsi;
  String kategori;
  String matkul;
  DateTime? tanggal;
  String prioritas;
  bool done;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.nama,
    this.deskripsi = '',
    this.kategori = 'Kuliah',
    this.matkul = '',
    this.tanggal,
    this.prioritas = 'Sedang',
    this.done = false,
    required this.createdAt,
  });
}
