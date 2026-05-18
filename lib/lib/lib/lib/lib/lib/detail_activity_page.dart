import 'package:flutter/material.dart';
import 'dashboard_page.dart';

class DetailActivityPage extends StatelessWidget {
  final Activity activity;
  final int index;

  const DetailActivityPage({
    super.key,
    required this.activity,
    required this.index,
  });

  IconData _getIcon() {
    final icons = [
      Icons.code,
      Icons.fitness_center,
      Icons.menu_book,
      Icons.restaurant,
      Icons.self_improvement,
      Icons.task,
      Icons.work,
      Icons.school,
      Icons.music_note,
    ];
    return icons[index % icons.length];
  }

  @override
  Widget build(BuildContext context) {
    // === RESPONSIVE: MediaQuery ===
    final size = MediaQuery.of(context).size;
    final isLandscape = size.orientation == Orientation.landscape;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Aktivitas'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: isLandscape
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildIconSection(context)),
                  const SizedBox(width: 24),
                  Expanded(flex: 2, child: _buildDetailSection(context)),
                ],
              )
            : Column(
                children: [
                  _buildIconSection(context),
                  const SizedBox(height: 24),
                  _buildDetailSection(context),
                ],
              ),
      ),
    );
  }

  // === ICON SECTION ===
  Widget _buildIconSection(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 16),
          CircleAvatar(
            radius: 50,
            backgroundColor: const Color(0xFF1565C0).withOpacity(0.1),
            child: Icon(
              _getIcon(),
              color: const Color(0xFF1565C0),
              size: 48,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Aktivitas #${index + 1}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  // === DETAIL SECTION ===
  Widget _buildDetailSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // === NAMA AKTIVITAS ===
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.label, color: Color(0xFF1565C0)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nama Aktivitas',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activity.nama,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // === DESKRIPSI ===
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.description, color: Color(0xFF1565C0)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Deskripsi',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activity.deskripsi.isNotEmpty
                            ? activity.deskripsi
                            : 'Tidak ada deskripsi',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // === WAKTU ===
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.access_time, color: Color(0xFF1565C0)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Waktu',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activity.waktu.isNotEmpty
                            ? activity.waktu
                            : 'Tidak ditentukan',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // === TOMBOL KEMBALI ===
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('KEMBALI KE DASHBOARD'),
          ),
        ),
      ],
    );
  }
}