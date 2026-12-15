import 'package:flutter_test/flutter_test.dart';

import '../../lib/modul 7/data/fake_repository_tugas.dart';
import '../../lib/modul 7/domain/tugas.dart';

import '../../lib/modul 7/presentation/view_model_daftar_tugas.dart';

void main() {
  late FakeRepositoriTugas fakeRepository;
  late ViewModelDaftarTugas viewModel;

  final tugasContoh = Tugas(
    id: '1',
    judul: 'Belajar Flutter',
    mataKuliah: 'Pemrograman Perangkat Bergerak',
    selesai: false,
    dibuatPada: '2026-12-05',
    prioritas: 2,
  );

  setUp(() {
    fakeRepository = FakeRepositoriTugas(dataAwal: [tugasContoh]);

    viewModel = ViewModelDaftarTugas(fakeRepository);
  });

  tearDown(() {
    viewModel.dispose();
  });

  group('Pengujian ViewModel Daftar Tugas', () {
    test('Berhasil memuat daftar tugas', () async {
      await viewModel.muat();

      expect(viewModel.state.daftar.length, 1);
      expect(viewModel.state.daftar.first.judul, 'Belajar Flutter');
    });

    test('Menampilkan kondisi data kosong', () async {
      fakeRepository = FakeRepositoriTugas();

      viewModel.dispose();
      viewModel = ViewModelDaftarTugas(fakeRepository);

      await viewModel.muat();

      expect(viewModel.state.kosong, true);
    });

    test('Menampilkan kondisi error', () async {
      fakeRepository.gagalSaatMuat = true;

      await viewModel.muat();

      expect(viewModel.state.adaGagal, true);
    });

    test('Berhasil menambahkan tugas', () async {
      final berhasil = await viewModel.tambah(
        judul: 'Mengerjakan UAS',
        mataKuliah: 'PPM',
      );

      expect(berhasil, true);
      expect(viewModel.state.daftar.length, 2);
    });

    test('Menolak judul tugas kosong', () async {
      final berhasil = await viewModel.tambah(judul: '', mataKuliah: 'PPM');

      expect(berhasil, false);
    });

    test('Berhasil mengubah status tugas', () async {
      await viewModel.muat();

      final berhasil = await viewModel.ubahStatus(tugasContoh);

      expect(berhasil, true);
      expect(viewModel.state.daftar.first.selesai, true);
    });

    test('Berhasil menghapus tugas', () async {
      final berhasil = await viewModel.hapus('1');

      expect(berhasil, true);
      expect(viewModel.state.daftar, isEmpty);
    });
  });
}
