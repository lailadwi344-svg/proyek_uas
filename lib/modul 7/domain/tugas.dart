class Tugas {
  final String id;
  final String judul;
  final String mataKuliah;
  final bool selesai;
  final String dibuatPada;
  final int prioritas;

  const Tugas({
    required this.id,
    required this.judul,
    required this.mataKuliah,
    required this.dibuatPada,
    this.selesai = false,
    this.prioritas = 2,
  });

  // Mengubah Map menjafi object tugas
  factory Tugas.fromMap(Map<String, dynamic> map) {
    final status = map['selesai'];

    return Tugas(
      id: map['id'].toString(),
      judul: map['judul'] as String,
      mataKuliah: map['matakuliah'] as String,
      dibuatPada: map['dibuatpada'] as String,
      selesai: status == true || status == 1,
      prioritas: (map['prioritas'] as num?)?.toInt() ?? 2,
    );
  }

  // Mengubah object tugas menjadi Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'judul': judul,
      'matakuliah': mataKuliah,
      'selesai': selesai ? 1 : 0,
      'dibuatpada': dibuatPada,
      'prioritas': prioritas,
    };
  }

  // Mengubah data tanpa mengubah object lama
  Tugas salinDengan({
    String? judul,
    String? mataKuliah,
    bool? selesai,
    int? prioritas,
  }) {
    return Tugas(
      id: id,
      judul: judul ?? this.judul,
      mataKuliah: mataKuliah ?? this.mataKuliah,
      dibuatPada: dibuatPada,
      selesai: selesai ?? this.selesai,
      prioritas: prioritas ?? this.prioritas,
    );
  }

  // Label prioritas
  static String labelPrioritas(int prioritas) {
    switch (prioritas) {
      case 1:
        return 'Tinggi';
      case 3:
        return 'Rendah';
      default:
        return 'Sedang';
    }
  }

  // Membaca tanggal
  static DateTime? bacaTanggal(Tugas tugas) {
    return DateTime.tryParse(tugas.dibuatPada);
  }

  // Membandingkan objeck
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Tugas &&
            other.id == id &&
            other.judul == judul &&
            other.mataKuliah == mataKuliah &&
            other.selesai == selesai &&
            other.dibuatPada == dibuatPada &&
            other.prioritas == prioritas);
  }

  @override
  int get hashCode =>
      Object.hash(id, judul, mataKuliah, selesai, dibuatPada, prioritas);

  @override
  String toString() {
    return 'Tugas{$id, "$judul", selesai: $selesai}';
  }
}
