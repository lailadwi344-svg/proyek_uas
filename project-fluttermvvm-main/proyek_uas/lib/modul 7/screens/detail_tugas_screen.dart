import 'package:flutter/material.dart';

import '../domain/tugas.dart';

class DetailTugasScreen extends StatelessWidget {
  const DetailTugasScreen({super.key, required this.tugas});

  final Tugas tugas;

  @override
  Widget build(BuildContext context) {
    final tanggal = Tugas.bacaTanggal(tugas);

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Tugas')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.assignment_rounded,
            size: 64,
            color: Color(0xFF0284C7),
          ),
          const SizedBox(height: 20),
          Text(
            tugas.judul,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          _InfoDetail(
            label: 'Mata kuliah',
            value: tugas.mataKuliah.trim().isEmpty
                ? 'Tidak dicantumkan'
                : tugas.mataKuliah,
            icon: Icons.menu_book_outlined,
          ),
          _InfoDetail(
            label: 'Status',
            value: tugas.selesai ? 'Selesai' : 'Belum selesai',
            icon: tugas.selesai
                ? Icons.check_circle_outline
                : Icons.pending_outlined,
          ),
          _InfoDetail(
            label: 'Prioritas',
            value: Tugas.labelPrioritas(tugas.prioritas),
            icon: Icons.flag_outlined,
          ),
          _InfoDetail(
            label: 'Tanggal dibuat',
            value: tanggal == null
                ? tugas.dibuatPada
                : '${tanggal.day}/${tanggal.month}/${tanggal.year}',
            icon: Icons.calendar_today_outlined,
          ),
        ],
      ),
    );
  }
}

class _InfoDetail extends StatelessWidget {
  const _InfoDetail({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(label),
        subtitle: Text(value),
      ),
    );
  }
}
