import 'package:flutter/material.dart';
import 'add_activity_page.dart';
import 'detail_activity_page.dart';

// === MODEL AKTIVITAS ===
class Activity {
  String nama;
  String deskripsi;
  String waktu;

  Activity({
    required this.nama,
    this.deskripsi = '',
    this.waktu = '',
  });
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // === MIN 5 DATA AWAL ===
  final List<Activity> _activities = [
    Activity(
      nama: 'Belajar Flutter',
      deskripsi: 'Mempelajari dasar Flutter dan Dart programming',
      waktu: '08:00 - 10:00',
    ),
    Activity(
      nama: 'Olahraga',
      deskripsi: 'Jogging di taman kota selama 30 menit',
      waktu: '06:00 - 06:30',
    ),
    Activity(
      nama: 'Membaca Buku',
      deskripsi: 'Membaca buku Atomic Habits karya James Clear',
      waktu: '13:00 - 14:00',
    ),
    Activity(
      nama: 'Memasak',
      deskripsi: 'Memasak makan siang untuk keluarga',
      waktu: '11:00 - 12:00',
    ),
    Activity(
      nama: 'Meditasi',
      deskripsi: 'Meditasi pagi untuk relaksasi pikiran',
      waktu: '05:30 - 06:00',
    ),
  ];

  // === ICON BERDASARKAN INDEX ===
  IconData _getIcon(int index) {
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

  // === NAVIGASI: Tambah Aktivitas ===
  void _navigateToAddActivity() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddActivityPage()),
    );

    // Menyimpan data baru ke list menggunakan setState()
    if (result != null && result is Activity) {
      setState(() {
        _activities.add(result);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Aktivitas "${result.nama}" berhasil ditambahkan!'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  // === NAVIGASI: Detail Aktivitas ===
  void _navigateToDetail(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailActivityPage(
          activity: _activities[index],
          index: index,
        ),
      ),
    );
  }

  // === LOGOUT ===
  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Apakah Anda yakin ingin logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // === RESPONSIVE: MediaQuery ===
    final size = MediaQuery.of(context).size;
    final isLandscape = size.orientation == Orientation.landscape;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _logout,
          ),
        ],
      ),
      body: Column(
        children: [
          // === HEADER PROFIL ===
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF1565C0),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,
                  backgroundImage: const NetworkImage(
                    'https://i.pravatar.cc/300?img=11',
                  ),
                  onBackgroundImageError: (_, __) {},
                  child: const Icon(Icons.person, size: 32),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Jibran Pratama',
                        style: Theme.of(context)
                            .textTheme
                            .headlineLarge
                            ?.copyWith(fontSize: 19),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'NIM: 2411500024',
                        style:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.white70,
                                ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text(
                      '${_activities.length}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'Aktivitas',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // === JUDUL DAFTAR ===
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(Icons.list_alt, color: Color(0xFF1565C0)),
                const SizedBox(width: 8),
                Text(
                  'Daftar Aktivitas',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // === LIST AKTIVITAS (Responsive) ===
          Expanded(
            child: isLandscape
                ? _buildGridView()
                : _buildListView(),
          ),
        ],
      ),

      // === FAB: Tombol Tambah (+) ===
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddActivity,
        backgroundColor: const Color(0xFF1565C0),
        tooltip: 'Tambah Aktivitas',
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  // === LISTVIEW (Portrait) ===
  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 80),
      itemCount: _activities.length,
      itemBuilder: (context, index) {
        return _buildActivityCard(index);
      },
    );
  }

  // === GRIDVIEW (Landscape) ===
  Widget _buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.only(bottom: 80),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3.5,
        crossAxisSpacing: 8,
        mainAxisSpacing: 4,
      ),
      itemCount: _activities.length,
      itemBuilder: (context, index) {
        return _buildActivityCard(index);
      },
    );
  }

  // === CARD AKTIVITAS ===
  Widget _buildActivityCard(int index) {
    final activity = _activities[index];
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _navigateToDetail(index),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Icon
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFF1565C0).withOpacity(0.1),
                child: Icon(
                  _getIcon(index),
                  color: const Color(0xFF1565C0),
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),

              // Nama & Deskripsi
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity.nama,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontSize: 15),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      activity.deskripsi,
                      style: Theme.of(context).textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Waktu
              if (activity.waktu.isNotEmpty) ...[
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF42A5F5).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    activity.waktu,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF1565C0),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],

              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}