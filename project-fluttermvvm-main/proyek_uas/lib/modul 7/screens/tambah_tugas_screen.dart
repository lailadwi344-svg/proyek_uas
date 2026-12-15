import 'package:flutter/material.dart';

import '../presentation/view_model_daftar_tugas.dart';

class TambahTugasScreen extends StatefulWidget {
  const TambahTugasScreen({super.key, required this.viewModel});

  final ViewModelDaftarTugas viewModel;

  @override
  State<TambahTugasScreen> createState() => _TambahTugasScreenState();
}

class _TambahTugasScreenState extends State<TambahTugasScreen> {
  final _judulController = TextEditingController();
  final _mataKuliahController = TextEditingController();

  int _prioritas = 2;
  bool _sedangMenyimpan = false;

  @override
  void dispose() {
    _judulController.dispose();
    _mataKuliahController.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (_judulController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Judul tugas wajib diisi.')));
      return;
    }

    setState(() => _sedangMenyimpan = true);

    final berhasil = await widget.viewModel.tambah(
      judul: _judulController.text.trim(),
      mataKuliah: _mataKuliahController.text.trim(),
      prioritas: _prioritas,
    );

    if (!mounted) return;

    setState(() => _sedangMenyimpan = false);

    if (berhasil) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.viewModel.state.pesanGagal ?? 'Tugas gagal disimpan.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Tugas')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Buat tugas baru',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Lengkapi informasi tugas yang ingin kamu catat.'),
          const SizedBox(height: 24),
          TextField(
            controller: _judulController,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Judul tugas',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.assignment_outlined),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _mataKuliahController,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Mata kuliah (opsional)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.menu_book_outlined),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            initialValue: _prioritas,
            decoration: const InputDecoration(
              labelText: 'Prioritas',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.flag_outlined),
            ),
            items: const [
              DropdownMenuItem(value: 1, child: Text('Tinggi')),
              DropdownMenuItem(value: 2, child: Text('Sedang')),
              DropdownMenuItem(value: 3, child: Text('Rendah')),
            ],
            onChanged: _sedangMenyimpan
                ? null
                : (value) {
                    if (value != null) {
                      setState(() => _prioritas = value);
                    }
                  },
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _sedangMenyimpan ? null : _simpan,
            icon: _sedangMenyimpan
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.save_outlined),
            label: Text(_sedangMenyimpan ? 'Menyimpan...' : 'Simpan Tugas'),
          ),
        ],
      ),
    );
  }
}
