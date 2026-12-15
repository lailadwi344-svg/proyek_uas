import 'package:flutter_test/flutter_test.dart';

import 'package:proyek_uas/modul%207/data/sumber_tugas_memori.dart';
import 'package:proyek_uas/modul%207/data/repository_tugas_memori.dart';
import 'package:proyek_uas/modul%207/domain/kegagalan.dart';

void main() {
  late SumberTugasMemori sumber;
  late RepositoriTugasMemori repository;

  setUp(() {
    sumber = SumberTugasMemori(denganContoh: false);

    repository = RepositoriTugasMemori(sumber, jam: () => '2026-12-05');
  });

  group('Pengujian Repository Tugas', () {
    test('Mengambil daftar tugas', () async {
      final hasil = await repository.muatSemua();

      expect(hasil, isEmpty);
    });

    test('Menambahkan tugas baru', () async {
      final hasil = await repository.tambah(
        judul: 'Mengerjakan UAS',
        mataKuliah: 'Pemrograman Perangkat Bergerak',
      );

      expect(hasil.judul, 'Mengerjakan UAS');
      expect(hasil.mataKuliah, 'Pemrograman Perangkat Bergerak');

      final daftar = await repository.muatSemua();

      expect(daftar.length, 1);
    });

    test('Mengubah status tugas', () async {
      final tugas = await repository.tambah(
        judul: 'Mengerjakan laporan',
        mataKuliah: 'Basis Data',
      );

      await repository.ubahStatus(tugas);

      final daftar = await repository.muatSemua();

      expect(daftar.first.selesai, true);
    });

    test('Menghapus tugas', () async {
      final tugas = await repository.tambah(
        judul: 'Belajar Flutter',
        mataKuliah: 'PPM',
      );

      await repository.hapus(tugas.id);

      final daftar = await repository.muatSemua();

      expect(daftar, isEmpty);
    });

    test('Menolak judul tugas kosong', () async {
      expect(
        () => repository.tambah(judul: ' ', mataKuliah: 'PPM'),
        throwsA(isA<JudulKosong>()),
      );
    });

    test('Gagal menghapus tugas yang tidak ditemukan', () async {
      expect(
        () => repository.hapus('id-tidak-ada'),
        throwsA(isA<TugasTidakDitemukan>()),
      );
    });
  });
}
