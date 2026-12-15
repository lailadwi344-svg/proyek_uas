import 'package:flutter/material.dart';

import '../domain/tugas.dart';

class KartuTugas extends StatelessWidget {
  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onUbahStatus,
    required this.onHapus,
    this.onDetail,
    this.sedangSibuk = false,
  });

  final Tugas tugas;
  final VoidCallback onUbahStatus;
  final VoidCallback onHapus;
  final VoidCallback? onDetail;
  final bool sedangSibuk;

  @override
  Widget build(BuildContext context) {
    final bool selesai = tugas.selesai;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(
        color: selesai ? const Color(0xFFF0F4F8) : Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: selesai ? const Color(0xFFE0E7EF) : const Color(0xFFE8EDF4),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 9,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 12),
        child: Row(
          children: [
            Checkbox(
              value: selesai,
              activeColor: const Color(0xFF1769AA),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              onChanged: sedangSibuk ? null : (_) => onUbahStatus(),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: onDetail,
                    child: Text(
                      tugas.judul,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: selesai
                            ? Colors.blueGrey
                            : const Color(0xFF26384B),
                        decoration: selesai
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 5,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _LencanaPrioritas(prioritas: tugas.prioritas),
                      if (tugas.mataKuliah.trim().isNotEmpty)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.menu_book_rounded,
                              size: 14,
                              color: Colors.blueGrey,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              tugas.mataKuliah,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.blueGrey,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 5),
            sedangSibuk
                ? const SizedBox(
                    width: 23,
                    height: 23,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : IconButton(
                    tooltip: 'Hapus tugas',
                    onPressed: onHapus,
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      color: Color(0xFFE05252),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

class _LencanaPrioritas extends StatelessWidget {
  const _LencanaPrioritas({required this.prioritas});

  final int prioritas;

  @override
  Widget build(BuildContext context) {
    final (Color latar, Color depan, IconData ikon) = switch (prioritas) {
      1 => (
        const Color(0xFFFFE3E3),
        const Color(0xFFC62828),
        Icons.keyboard_double_arrow_up,
      ),
      3 => (
        const Color(0xFFE9EDF2),
        const Color(0xFF596675),
        Icons.keyboard_arrow_down,
      ),
      _ => (const Color(0xFFDCEEFF), const Color(0xFF1769AA), Icons.remove),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 13, color: depan),
          const SizedBox(width: 3),
          Text(
            Tugas.labelPrioritas(prioritas),
            style: TextStyle(
              color: depan,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
