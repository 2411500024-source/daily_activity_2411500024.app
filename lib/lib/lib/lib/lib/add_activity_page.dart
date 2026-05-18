import 'package:flutter/material.dart';
import 'dashboard_page.dart';

class AddActivityPage extends StatefulWidget {
  const AddActivityPage({super.key});

  @override
  State<AddActivityPage> createState() => _AddActivityPageState();
}

class _AddActivityPageState extends State<AddActivityPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _waktuController = TextEditingController();

  // === LOGIC: Simpan Aktivitas & Kembali ke Dashboard ===
  void _saveActivity() {
    if (_formKey.currentState!.validate()) {
      final newActivity = Activity(
        nama: _namaController.text.trim(),
        deskripsi: _deskripsiController.text.trim(),
        waktu: _waktuController.text.trim(),
      );

      // Kembali ke Dashboard dengan membawa data
      Navigator.pop(context, newActivity);
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _deskripsiController.dispose();
    _waktuController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Aktivitas'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === HEADER ===
              const Icon(
                Icons.add_task,
                size: 64,
                color: Color(0xFF1565C0),
              ),
              const SizedBox(height: 8),
              Text(
                'Tambah Aktivitas Baru',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                'Isi form di bawah untuk menambahkan aktivitas',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 28),

              // === NAMA AKTIVITAS ===
              TextFormField(
                controller: _namaController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Nama Aktivitas *',
                  prefixIcon: Icon(Icons.label_outline),
                  hintText: 'Contoh: Belajar Flutter',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama aktivitas wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // === DESKRIPSI ===
              TextFormField(
                controller: _deskripsiController,
                textInputAction: TextInputAction.next,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                  prefixIcon: Icon(Icons.description_outlined),
                  hintText: 'Deskripsi aktivitas (opsional)',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 16),

              // === WAKTU ===
              TextFormField(
                controller: _waktuController,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'Waktu',
                  prefixIcon: Icon(Icons.access_time),
                  hintText: 'Contoh: 08:00 - 10:00',
                ),
                onFieldSubmitted: (_) => _saveActivity(),
              ),
              const SizedBox(height: 32),

              // === TOMBOL SIMPAN ===
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _saveActivity,
                  icon: const Icon(Icons.save),
                  label: const Text('SIMPAN'),
                ),
              ),
              const SizedBox(height: 12),

              // === TOMBOL BATAL ===
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                  label: const Text('BATAL'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}