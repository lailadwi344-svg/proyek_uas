import 'package:flutter/foundation.dart';

import '../domain/kegagalan.dart';
import '../domain/repository_tugas.dart';
import '../domain/tugas.dart';
import 'state_daftar_tugas.dart';

class ViewModelDaftarTugas extends ChangeNotifier {
  ViewModelDaftarTugas(this.repositori);

  final RepositoriTugas repositori;

  StateDaftarTugas _state = const StateDaftarTugas();

  StateDaftarTugas get state => _state;

  bool _dibuang = false;

  @override
  void dispose() {
    _dibuang = true;
    super.dispose();
  }

  void _ubah(StateDaftarTugas baru) {
    if (_dibuang) return;

    _state = baru;
    notifyListeners();
  }

  // Memuat seluruh daftar tugas.
  Future<void> muat() async {
    _ubah(const StateDaftarTugas(status: StatusMuat.memuat));

    try {
      final List<Tugas> daftar = await repositori.muatSemua();

      _ubah(StateDaftarTugas(status: StatusMuat.siap, daftar: daftar));
    } on Kegagalan catch (e) {
      _ubah(StateDaftarTugas(status: StatusMuat.gagal, pesanGagal: e.pesan));
    } catch (e) {
      debugPrint('Error memuat tugas: $e');

      _ubah(
        const StateDaftarTugas(
          status: StatusMuat.gagal,
          pesanGagal: 'Terjadi kesalahan. Silakan coba lagi.',
        ),
      );
    }
  }

  // Menambahkan tugas baru.
  Future<bool> tambah({
    required String judul,
    required String mataKuliah,
    int prioritas = 2,
  }) async {
    // Validasi judul kosong.
    final judulBersih = judul.trim();

    if (judulBersih.isEmpty) {
      _ubah(_state.salinDengan(pesanGagal: 'Judul tugas tidak boleh kosong.'));
      return false;
    }

    try {
      await repositori.tambah(
        judul: judulBersih,
        mataKuliah: mataKuliah.trim(),
        prioritas: prioritas.clamp(1, 3).toInt(),
      );

      await muat();
      return true;
    } on Kegagalan catch (k) {
      _ubah(_state.salinDengan(pesanGagal: k.pesan));
      return false;
    } catch (e) {
      debugPrint('Gagal menambahkan tugas: $e');

      _ubah(_state.salinDengan(pesanGagal: 'Tugas gagal disimpan. Coba lagi.'));
      return false;
    }
  }

  // Mengubah status tugas.
  Future<bool> ubahStatus(Tugas tugas) async {
    try {
      await repositori.ubahStatus(tugas);
      await muat();
      return true;
    } on Kegagalan catch (e) {
      _ubah(_state.salinDengan(pesanGagal: e.pesan));
      return false;
    } catch (e) {
      debugPrint('Error mengubah status: $e');

      _ubah(
        _state.salinDengan(pesanGagal: 'Status tugas gagal diubah. Coba lagi.'),
      );
      return false;
    }
  }

  // Menghapus tugas.
  Future<bool> hapus(String id) async {
    if (id.trim().isEmpty) {
      _ubah(_state.salinDengan(pesanGagal: 'ID tugas tidak valid.'));
      return false;
    }

    try {
      await repositori.hapus(id);
      await muat();
      return true;
    } on Kegagalan catch (e) {
      _ubah(_state.salinDengan(pesanGagal: e.pesan));
      return false;
    } catch (e) {
      debugPrint('Error menghapus tugas: $e');

      _ubah(_state.salinDengan(pesanGagal: 'Tugas gagal dihapus. Coba lagi.'));
      return false;
    }
  }

  // Membersihkan pesan error.
  void bersihkanPesanGagal() {
    if (_state.pesanGagal == null) return;

    _ubah(_state.salinDengan(hapusPesanGagal: true));
  }
}
