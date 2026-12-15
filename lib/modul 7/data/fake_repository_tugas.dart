import '../domain/repository_tugas.dart';
import '../domain/tugas.dart';
import '../domain/kegagalan.dart';

class FakeRepositoriTugas implements RepositoriTugas {
  FakeRepositoriTugas({List<Tugas>? dataAwal})
    : _daftar = List<Tugas>.from(dataAwal ?? []);

  final List<Tugas> _daftar;

  bool gagalSaatMuat = false;
  bool gagalSaatTulis = false;

  @override
  Future<List<Tugas>> muatSemua() async {
    if (gagalSaatMuat) {
      throw const SumberDataGagal();
    }

    return List<Tugas>.from(_daftar);
  }

  @override
  Future<Tugas> tambah({
    required String judul,
    required String mataKuliah,
    int prioritas = 2,
  }) async {
    if (gagalSaatTulis) {
      throw const SumberDataGagal();
    }

    if (judul.trim().isEmpty) {
      throw const JudulKosong();
    }

    final tugas = Tugas(
      id: 'fake-${_daftar.length + 1}',
      judul: judul.trim(),
      mataKuliah: mataKuliah.trim(),
      selesai: false,
      dibuatPada: '2026-12-05',
      prioritas: prioritas,
    );

    _daftar.add(tugas);
    return tugas;
  }

  @override
  Future<void> ubahStatus(Tugas tugas) async {
    if (gagalSaatTulis) {
      throw const SumberDataGagal();
    }

    final index = _daftar.indexWhere((item) => item.id == tugas.id);

    if (index == -1) {
      throw TugasTidakDitemukan(tugas.id);
    }

    _daftar[index] = tugas.salinDengan(selesai: !tugas.selesai);
  }

  @override
  Future<void> hapus(String id) async {
    if (gagalSaatTulis) {
      throw const SumberDataGagal();
    }

    final index = _daftar.indexWhere((item) => item.id == id);

    if (index == -1) {
      throw TugasTidakDitemukan(id);
    }

    _daftar.removeAt(index);
  }
}
