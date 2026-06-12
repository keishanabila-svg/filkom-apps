import 'package:flutter/material.dart';

void main() {
  runApp(const FilkomApp());
}

// ============================================================
// ROOT APP
// MaterialApp dengan tema warna FILKOM UB (navy + orange)
// ============================================================
class FilkomApp extends StatelessWidget {
  const FilkomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FILKOM Apps – Portal Mahasiswa UB',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1a2744),
          primary: const Color(0xFF1a2744),
          secondary: const Color(0xFFf97316),
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

// ============================================================
// WARNA GLOBAL
// ============================================================
const kNavy       = Color(0xFF1a2744);
const kNavyMid    = Color(0xFF243055);
const kOrange     = Color(0xFFf97316);
const kBlue       = Color(0xFF3f51b5);
const kBlueLight  = Color(0xFFe8edf8);
const kGreen      = Color(0xFF22c55e);
const kGreenLight = Color(0xFFf0fdf4);
const kAmber      = Color(0xFFf59e0b);
const kGray       = Color(0xFF6b7280);
const kGrayLight  = Color(0xFFf3f4f6);
const kBorder     = Color(0xFFe2e8f0);
const kText       = Color(0xFF1e293b);
const kTextMuted  = Color(0xFF64748b);

// ============================================================
// MAIN SHELL – Sidebar + Konten
// Menggunakan StatefulWidget agar bisa ganti halaman aktif
// ============================================================
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  // Daftar halaman yang bisa diakses dari sidebar
  final List<Map<String, dynamic>> _pages = [
    {'label': 'Dashboard',  'icon': Icons.dashboard_rounded,     'breadcrumb': 'BERANDA'},
    {'label': 'Akademik',   'icon': Icons.menu_book_rounded,     'breadcrumb': 'BERANDA / AKADEMIK'},
    {'label': 'Penelitian', 'icon': Icons.science_rounded,       'breadcrumb': 'BERANDA / PENELITIAN'},
    {'label': 'Fasilitas',  'icon': Icons.business_rounded,      'breadcrumb': 'BERANDA / FASILITAS'},
    {'label': 'Konseling',  'icon': Icons.volunteer_activism_rounded, 'breadcrumb': 'BERANDA / KONSELING'},
    {'label': 'Profil',     'icon': Icons.person_rounded,        'breadcrumb': 'BERANDA / PROFIL'},
    {'label': 'Pengumuman', 'icon': Icons.campaign_rounded,      'breadcrumb': 'BERANDA / PENGUMUMAN'},
  ];

  Widget _buildPage(int index) {
    switch (index) {
      case 0: return const DashboardPage();
      case 4: return const KonselingPage();
      case 5: return const ProfilPage();
      default: return PlaceholderPage(title: _pages[index]['label']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf0f2f7),
      body: Row(
        children: [
          // ── SIDEBAR ──────────────────────────────────────
          _Sidebar(
            pages: _pages,
            selectedIndex: _selectedIndex,
            onSelect: (i) => setState(() => _selectedIndex = i),
          ),
          // ── MAIN CONTENT ─────────────────────────────────
          Expanded(
            child: Column(
              children: [
                // Top Bar
                _TopBar(
                  breadcrumb: _pages[_selectedIndex]['breadcrumb'],
                  title: _pages[_selectedIndex]['label'],
                ),
                // Halaman aktif
                Expanded(
                  child: _buildPage(_selectedIndex),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// SIDEBAR WIDGET
// ============================================================
class _Sidebar extends StatelessWidget {
  final List<Map<String, dynamic>> pages;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const _Sidebar({
    required this.pages,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: kNavy,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Brand
          Container(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0x20ffffff))),
            ),
            child: Row(children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(
                  color: kOrange, borderRadius: BorderRadius.circular(10)),
                alignment: Alignment.center,
                child: const Text('F',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
              ),
              const SizedBox(width: 10),
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('FILKOM Apps', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                Text('Portal Mahasiswa UB', style: TextStyle(color: Color(0x80ffffff), fontSize: 11)),
              ]),
            ]),
          ),
          // User Info
          Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: kNavyMid, borderRadius: BorderRadius.circular(8)),
            child: Row(children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(
                  color: kBlue, shape: BoxShape.circle,
                  border: Border.all(color: kGreen, width: 2)),
                alignment: Alignment.center,
                child: const Text('BL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 8),
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Bahlil Lahadalia', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                Text('255150700111001', style: TextStyle(color: Color(0x80ffffff), fontSize: 10)),
                Text('Teknik Informatika', style: TextStyle(color: kOrange, fontSize: 10, fontWeight: FontWeight.w500)),
                Text('Semester 2', style: TextStyle(color: Color(0x60ffffff), fontSize: 10)),
              ]),
            ]),
          ),
          // Menu Utama
          _sidebarLabel('MENU UTAMA'),
          ...pages.sublist(0, 6).asMap().entries.map((e) =>
            _NavItem(label: e.value['label'], icon: e.value['icon'],
              isActive: selectedIndex == e.key, onTap: () => onSelect(e.key))),
          _sidebarLabel('LAINNYA'),
          _NavItem(label: pages[6]['label'], icon: pages[6]['icon'],
            isActive: selectedIndex == 6, onTap: () => onSelect(6)),
          const Spacer(),
          // Logout
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.arrow_back, color: Color(0x99ffffff), size: 16),
              label: const Text('Keluar', style: TextStyle(color: Color(0x99ffffff), fontSize: 13)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sidebarLabel(String label) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 4),
    child: Text(label,
      style: const TextStyle(color: Color(0x59ffffff), fontSize: 10,
        fontWeight: FontWeight.w600, letterSpacing: 1)),
  );
}

class _NavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({required this.label, required this.icon,
    required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
      child: Material(
        color: isActive ? kOrange : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(children: [
              Icon(icon, color: isActive ? Colors.white : const Color(0xA6ffffff), size: 16),
              const SizedBox(width: 10),
              Text(label, style: TextStyle(
                color: isActive ? Colors.white : const Color(0xA6ffffff),
                fontSize: 13, fontWeight: FontWeight.w500)),
            ]),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// TOP BAR
// ============================================================
class _TopBar extends StatelessWidget {
  final String breadcrumb;
  final String title;
  const _TopBar({required this.breadcrumb, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
  height: 64,
  padding: const EdgeInsets.symmetric(horizontal: 24),
  decoration: const BoxDecoration(
    color: Colors.white,
    border: Border(
      bottom: BorderSide(color: kBorder),
    ),
  ),
      child: Row(children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(breadcrumb, style: const TextStyle(fontSize: 11, color: kTextMuted, letterSpacing: 1)),
            Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: kText)),
          ]),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: kGrayLight, borderRadius: BorderRadius.circular(20),
            border: Border.all(color: kBorder)),
          child: const Row(children: [
            Icon(Icons.search, size: 14, color: kTextMuted),
            SizedBox(width: 8),
            Text('Cari layanan…', style: TextStyle(color: kTextMuted, fontSize: 13)),
          ]),
        ),
        const SizedBox(width: 12),
        Stack(children: [
          Container(width: 38, height: 38,
            decoration: BoxDecoration(color: kGrayLight, shape: BoxShape.circle),
            child: const Icon(Icons.notifications_rounded, size: 18, color: kText)),
          Positioned(top: 2, right: 2,
            child: Container(width: 14, height: 14,
              decoration: const BoxDecoration(color: kOrange, shape: BoxShape.circle),
              child: const Center(child: Text('2', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold))))),
        ]),
        const SizedBox(width: 12),
        Container(width: 38, height: 38,
          decoration: const BoxDecoration(color: kBlue, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: const Text('BL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13))),
      ]),
    );
  }
}

// ============================================================
// DASHBOARD PAGE
// ============================================================
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Welcome Banner
        _WelcomeBanner(),
        const SizedBox(height: 20),
        // Stat Cards
        Row(children: [
          _StatCard(label: 'Mata Kuliah Aktif', value: '2',   sub: '▲ Semester 2',      color: kOrange, icon: Icons.menu_book_rounded),
          const SizedBox(width: 16),
          _StatCard(label: 'Tugas Pending',     value: '4',   sub: '2 deadline hari ini', color: kAmber,  icon: Icons.task_alt_rounded, subColor: Colors.red),
          const SizedBox(width: 16),
          _StatCard(label: 'Rata-rata Presensi',value: '91%', sub: '▲ Aman',             color: kGreen,  icon: Icons.check_circle_rounded, subColor: Color(0xFF16a34a)),
          const SizedBox(width: 16),
          _StatCard(label: 'Progres Skripsi',   value: '0%',  sub: 'Belum tersedia',     color: kBlue,   icon: Icons.school_rounded, subColor: kGray),
        ]),
        const SizedBox(height: 20),
        // Two column
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: _JadwalCard()),
          const SizedBox(width: 20),
          Expanded(child: Column(children: [
            _PengumumanCard(),
            const SizedBox(height: 16),
            _ProgresCard(),
          ])),
        ]),
        const SizedBox(height: 20),
        _NilaiCard(),
        const SizedBox(height: 20),
        _KegiatanCard(),
      ]),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [kNavy, kBlue],
          begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(12)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('SELAMAT DATANG KEMBALI',
          style: TextStyle(color: Color(0xB3ffffff), fontSize: 11, letterSpacing: 1.5)),
        const SizedBox(height: 4),
        const Text('Bahlil Lahadalia 👋',
          style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        const Text('Semester 2 • Teknik Informatika • Angkatan 2025',
          style: TextStyle(color: Color(0xB3ffffff), fontSize: 13)),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: kOrange, foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
          child: const Text('Lihat Jadwal Hari Ini →')),
      ]),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label, value, sub;
  final Color color, subColor;
  final IconData icon;

  const _StatCard({required this.label, required this.value, required this.sub,
    required this.color, required this.icon, this.subColor = kTextMuted});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 8, offset: Offset(0,2))],
        border: Border(left: BorderSide(color: color, width: 4))),
      child: Row(children: [
        Container(width: 44, height: 44,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 22)),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 12, color: kTextMuted)),
          Text(value, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: kText)),
          Text(sub, style: TextStyle(fontSize: 11, color: subColor)),
        ]),
      ]),
    ));
  }
}

class _JadwalCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('📅 Jadwal Kuliah Hari Ini',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          OutlinedButton(onPressed: () {},
            child: const Text('Lihat Semua', style: TextStyle(fontSize: 12))),
        ]),
        const Text('Senin, 1 Juni 2026', style: TextStyle(color: kTextMuted, fontSize: 12)),
        const SizedBox(height: 12),
        _ScheduleItem('Pemrograman Lanjut',  '08:00–10:00 • F2.4', 'Selesai',     kGreen,  0.85),
        _ScheduleItem('Aljabar Linier',      '10:00–12:00 • F3.6', 'Berlangsung', kBlue,   0.93),
        _ScheduleItem('Basis Data',          '13:00–15:00 • F2.1', 'Akan Datang', kGray,   0.78),
        _ScheduleItem('Kecerdasan Buatan',   '15:00–17:00 • Online','Akan Datang', kGray,  0.0),
      ]),
    );
  }
}

class _ScheduleItem extends StatelessWidget {
  final String title, time, status;
  final Color statusColor;
  final double progress;
  const _ScheduleItem(this.title, this.time, this.status, this.statusColor, this.progress);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          Text(time,  style: const TextStyle(color: kTextMuted, fontSize: 11)),
          if (progress > 0) ...[
            const SizedBox(height: 4),
            LinearProgressIndicator(value: progress,
              backgroundColor: kGrayLight, color: statusColor,
              minHeight: 4, borderRadius: BorderRadius.circular(2)),
          ],
        ])),
        const SizedBox(width: 12),
        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
          child: Text(status, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w600))),
      ]),
    );
  }
}

class _PengumumanCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('📢 Pengumuman Terbaru',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.only(left: 10),
        decoration: const BoxDecoration(
          border: Border(left: BorderSide(color: kOrange, width: 3))),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Pendaftaran Sidang Skripsi Gel. 2 – 2026',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
            Text('Dibuka hingga 20 Mei 2025 • Akademik',
              style: TextStyle(color: kTextMuted, fontSize: 11)),
          ])),
          Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xFFFFF7ED), borderRadius: BorderRadius.circular(20)),
            child: const Text('Baru', style: TextStyle(color: kOrange, fontSize: 10, fontWeight: FontWeight.bold))),
        ])),
      const SizedBox(height: 10),
      const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Jadwal UAS Semester Genap 2025/2026',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
        Text('26 April 2025 • Akademik',
          style: TextStyle(color: kTextMuted, fontSize: 11)),
      ]),
    ]));
  }
}

class _ProgresCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(child: Row(children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Progres Studi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 4),
        const Text('Target Lulus', style: TextStyle(color: kTextMuted, fontSize: 11)),
        const Text('Agustus 2025', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 8),
        SizedBox(width: 60, height: 60,
          child: Stack(alignment: Alignment.center, children: [
            CircularProgressIndicator(value: 40/144, strokeWidth: 8,
              backgroundColor: kGrayLight, color: kBlue),
            const Text('28%', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          ])),
        const SizedBox(height: 4),
        const Text('✔ On track', style: TextStyle(color: Color(0xFF16a34a), fontSize: 11)),
        const Text('Sisa 36 SKS', style: TextStyle(color: kTextMuted, fontSize: 11)),
      ])),
      const SizedBox(width: 16),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Layanan Cepat', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 8),
        Row(children: [
          _QuickBtn(Icons.credit_card_rounded, 'KRS'),
          const SizedBox(width: 8),
          _QuickBtn(Icons.article_rounded, 'Transkrip'),
          const SizedBox(width: 8),
          _QuickBtn(Icons.chat_bubble_rounded, 'Konseling'),
        ]),
      ])),
    ]));
  }
}

class _QuickBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  const _QuickBtn(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: kGrayLight, borderRadius: BorderRadius.circular(10)),
      child: Column(children: [
        Icon(icon, color: kBlue, size: 20),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500)),
      ]),
    ));
  }
}

class _NilaiCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final rows = [
      ['Kecerdasan Buatan', '3', '88', 'A', '4.0'],
      ['Sistem Operasi',    '3', '90', 'A', '4.0'],
      ['Rekayasa Perangkat Lunak', '3', '87', 'A', '4.0'],
      ['Jaringan Komputer', '2', '85', 'A', '4.0'],
    ];
    return _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('📊 Nilai Semester Lalu', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        Text('Semester 2 • IPS 4.00', style: TextStyle(color: kTextMuted, fontSize: 12)),
      ]),
      const SizedBox(height: 12),
      Table(
        border: TableBorder.all(color: kBorder, borderRadius: BorderRadius.circular(8)),
        columnWidths: const {0: FlexColumnWidth(3), 1: FlexColumnWidth(1),
          2: FlexColumnWidth(1), 3: FlexColumnWidth(1), 4: FlexColumnWidth(1), 5: FlexColumnWidth(1)},
        children: [
          TableRow(decoration: const BoxDecoration(color: kGrayLight),
            children: ['Mata Kuliah','SKS','Nilai','Grade','Bobot','Status']
              .map((h) => Padding(padding: const EdgeInsets.all(8),
                child: Text(h, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: kTextMuted))))
              .toList()),
          ...rows.map((r) => TableRow(children: [
            ...r.map((c) => Padding(padding: const EdgeInsets.all(8),
              child: Text(c, style: const TextStyle(fontSize: 12)))),
            Padding(padding: const EdgeInsets.all(8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: kGreenLight, borderRadius: BorderRadius.circular(20)),
                child: const Text('Lulus', style: TextStyle(color: Color(0xFF16a34a), fontSize: 11, fontWeight: FontWeight.w600)))),
          ])),
        ],
      ),
    ]));
  }
}

class _KegiatanCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('📅 Kegiatan Mendatang',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      const SizedBox(height: 12),
      _EventItem('15', 'Mei', 'Deadline Tugas RPL',       'Rekayasa Perangkat Lunak • 23:59', kOrange, '3 hari'),
      _EventItem('20', 'Mei', 'Sidang Proposal Skripsi',  'Ruang Seminar • 09:00 WIB',        kBlue,   '8 hari'),
      _EventItem('02', 'Jun', 'UAS Basis Data',           'Gedung A • 08:00–10:00 WIB',       kGreen,  '21 hari'),
    ]));
  }
}

class _EventItem extends StatelessWidget {
  final String day, month, title, sub, countdown;
  final Color color;
  const _EventItem(this.day, this.month, this.title, this.sub, this.color, this.countdown);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.07),
        borderRadius: BorderRadius.circular(8),
        border: Border(left: BorderSide(color: color, width: 4))),
      child: Row(children: [
        Column(children: [
          Text(day,   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
          Text(month, style: const TextStyle(fontSize: 11, color: kTextMuted)),
        ]),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          Text(sub,   style: const TextStyle(color: kTextMuted, fontSize: 12)),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
          child: Text(countdown, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600))),
      ]),
    );
  }
}

// ============================================================
// PROFIL PAGE
// ============================================================
class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});
  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  bool _notifJadwal = true;
  bool _notifAkademik = true;
  bool _notifDeadline = true;
  bool _notifKonseling = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Header Profil
        _Card(child: Row(children: [
          Container(width: 72, height: 72,
            decoration: BoxDecoration(
              color: kBlue, shape: BoxShape.circle,
              border: Border.all(color: kGreen, width: 3)),
            alignment: Alignment.center,
            child: const Text('BL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 26))),
          const SizedBox(width: 20),
          const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Bahlil Lahadalia', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text('255150700111001 • Teknik Informatika', style: TextStyle(color: kTextMuted, fontSize: 13)),
            Text('Angkatan 2025 • Semester 2', style: TextStyle(color: kTextMuted, fontSize: 13)),
            SizedBox(height: 8),
            Row(children: [
              _PillBadge('✔ Aktif', kGreen),
              SizedBox(width: 8),
              _PillBadge('📍 Malang, Jawa Timur', kGray),
            ]),
          ]),
          const Spacer(),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit, size: 14),
            label: const Text('Edit Profil'),
            style: ElevatedButton.styleFrom(backgroundColor: kOrange, foregroundColor: Colors.white)),
        ])),
        const SizedBox(height: 20),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Data Pribadi
          Expanded(child: _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('👤 Data Pribadi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 16),
            _formGrid([
              ['NAMA LENGKAP',   'Bahlil Lahadalia'],
              ['EMAIL AKTIF',    'bahlil.mbg@student.ub.ac.id'],
              ['NIM',            '255150700111001'],
              ['NO. TELEPON',    '+62 812-3456-7890'],
              ['TEMPAT LAHIR',   'Malang'],
              ['TANGGAL LAHIR',  '17 Agustus 2006'],
              ['JENIS KELAMIN',  'Laki-laki'],
              ['AGAMA',          'Islam'],
            ]),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: kOrange, foregroundColor: Colors.white),
              child: const Text('Simpan Perubahan')),
          ]))),
          const SizedBox(width: 20),
          // Info Akademik
          Expanded(child: _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('🎓 Info Akademik', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 16),
            _formRow('PROGRAM STUDI', 'Teknik Informatika'),
            const SizedBox(height: 8),
            _formRow('FAKULTAS', 'Fakultas Ilmu Komputer'),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: _formRow('ANGKATAN', '2025')),
              const SizedBox(width: 8),
              Expanded(child: _formRow('SEMESTER', '2 (Aktif)')),
            ]),
            const SizedBox(height: 8),
            _formRow('DOSEN PEMBIMBING', 'Dr. Budi Santoso, M.Kom'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: kBorder), borderRadius: BorderRadius.circular(10)),
              child: const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                _AkadStat('4.00', 'IPK'),
                _AkadStat('40',   'SKS Tempuh'),
                _AkadStat('104',  'Sisa SKS'),
              ])),
            const SizedBox(height: 20),
            const Text('🕐 Riwayat Login', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(height: 8),
            _LoginItem('Login berhasil',   '30 Mei 2026 • Chrome / Windows', true),
            _LoginItem('Login berhasil',   '12 Mei 2026 • Chrome / Windows', true),
            _LoginItem('Percobaan gagal',  '10 Mei 2026 • Mobile / Android', false),
            _LoginItem('Login berhasil',   '09 Mei 2026 • Firefox / Windows', true),
          ]))),
        ]),
        const SizedBox(height: 20),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Ganti Password
          Expanded(child: _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('🔒 Ganti Password', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 16),
            _formRow('PASSWORD LAMA', '••••••••••'),
            const SizedBox(height: 8),
            _formRow('PASSWORD BARU', 'Masukkan password baru…'),
            const SizedBox(height: 8),
            _formRow('KONFIRMASI PASSWORD BARU', 'Ulangi password baru…'),
            const SizedBox(height: 16),
            Row(children: [
              ElevatedButton(onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: kOrange, foregroundColor: Colors.white),
                child: const Text('Ganti Password')),
              const SizedBox(width: 12),
              OutlinedButton(onPressed: () {}, child: const Text('Batal')),
            ]),
          ]))),
          const SizedBox(width: 20),
          // Preferensi Notifikasi
          Expanded(child: _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('🔔 Preferensi Notifikasi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 16),
            _NotifItem('Jadwal Kuliah',         'Pengingat 30 menit sebelum kelas', _notifJadwal,    (v) => setState(() => _notifJadwal = v)),
            _NotifItem('Pengumuman Akademik',   'Notifikasi via email dan aplikasi', _notifAkademik,  (v) => setState(() => _notifAkademik = v)),
            _NotifItem('Deadline Tugas',        'Pengingat H-1 sebelum deadline',   _notifDeadline,  (v) => setState(() => _notifDeadline = v)),
            _NotifItem('Konseling',             'Update status sesi konseling',      _notifKonseling, (v) => setState(() => _notifKonseling = v)),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: kOrange, foregroundColor: Colors.white),
              child: const Text('Simpan Preferensi')),
          ]))),
        ]),
      ]),
    );
  }

  Widget _formGrid(List<List<String>> fields) {
    return Wrap(spacing: 12, runSpacing: 12,
      children: fields.map((f) => SizedBox(
        width: 200,
        child: _formRow(f[0], f[1]))).toList());
  }

  Widget _formRow(String label, String value) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600,
        color: kTextMuted, letterSpacing: 0.5)),
      const SizedBox(height: 4),
      Container(width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: kGrayLight, borderRadius: BorderRadius.circular(8),
          border: Border.all(color: kBorder)),
        child: Text(value, style: const TextStyle(fontSize: 13, color: kTextMuted))),
    ]);
  }
}

class _AkadStat extends StatelessWidget {
  final String value, label;
  const _AkadStat(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kBlue)),
      Text(label,  style: const TextStyle(fontSize: 11, color: kTextMuted)),
    ]);
  }
}

class _LoginItem extends StatelessWidget {
  final String title, sub;
  final bool success;
  const _LoginItem(this.title, this.sub, this.success);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: success ? kGreenLight : const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(8),
        border: Border(left: BorderSide(color: success ? kGreen : Colors.red, width: 3))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
          color: success ? const Color(0xFF16a34a) : Colors.red)),
        Text(sub,   style: const TextStyle(fontSize: 11, color: kTextMuted)),
      ]),
    );
  }
}

class _NotifItem extends StatelessWidget {
  final String title, sub;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _NotifItem(this.title, this.sub, this.value, this.onChanged);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          Text(sub,   style: const TextStyle(fontSize: 11, color: kTextMuted)),
        ])),
        Switch(value: value, onChanged: onChanged, activeColor: kOrange),
      ]),
    );
  }
}

// ============================================================
// KONSELING PAGE
// ============================================================
class KonselingPage extends StatefulWidget {
  const KonselingPage({super.key});
  @override
  State<KonselingPage> createState() => _KonselingPageState();
}

class _KonselingPageState extends State<KonselingPage> {
  String _mode = 'Tatap Muka';
  String _jenis = 'Akademik';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Banner
        Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [kNavy, Color(0xFF243a7c)],
              begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('LAYANAN KESEJAHTERAAN MAHASISWA',
                style: TextStyle(color: Color(0xB3ffffff), fontSize: 10, letterSpacing: 1.5)),
              SizedBox(height: 4),
              Text('Bimbingan & Konseling',
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              Text('Kami hadir untuk mendukung kesehatan mental dan akademik Anda',
                style: TextStyle(color: Color(0xB3ffffff), fontSize: 12)),
            ])),
            Row(children: [
              _KStat('5', 'TOTAL SESI'),
              const SizedBox(width: 12),
              _KStat('1', 'SESI AKTIF'),
              const SizedBox(width: 12),
              _KStat('✔ Terdaftar', 'STATUS', color: kGreen),
            ]),
          ]),
        ),
        const SizedBox(height: 20),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Form Booking
          Expanded(child: _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('📋 Form Booking Konseling',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 16),
            const Text('JENIS KONSELING',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: kTextMuted, letterSpacing: 0.5)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8,
              children: ['Akademik','Personal / Sosial','Karir & Masa Depan','Kesehatan Mental']
                .map((j) => GestureDetector(
                  onTap: () => setState(() => _jenis = j),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(
                      color: _jenis == j ? kBlueLight : Colors.white,
                      border: Border.all(color: _jenis == j ? kBlue : kBorder),
                      borderRadius: BorderRadius.circular(8)),
                    child: Text(j, style: TextStyle(
                      color: _jenis == j ? kBlue : kText, fontSize: 13)))))
                .toList()),
            const SizedBox(height: 12),
            _formField('TOPIK KONSELING', 'Kesulitan manajemen waktu dan tugas akademik'),
            const SizedBox(height: 12),
            _formField('PILIH KONSELOR', 'Dr. Rina Wahyuni, M.Psi – Psikolog Klinis'),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: _formField('TANGGAL SESI', '02 Juni 2026')),
              const SizedBox(width: 12),
              Expanded(child: _formField('WAKTU SESI', '10:00 – 11:00 WIB')),
            ]),
            const SizedBox(height: 12),
            const Text('MODE KONSELING',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: kTextMuted, letterSpacing: 0.5)),
            const SizedBox(height: 8),
            Row(children: ['Tatap Muka','Online (Zoom)','Telepon'].map((m) =>
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _mode = m),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: _mode == m ? kBlueLight : Colors.white,
                      border: Border.all(color: _mode == m ? kBlue : kBorder),
                      borderRadius: BorderRadius.circular(8)),
                    alignment: Alignment.center,
                    child: Text(m, style: TextStyle(
                      color: _mode == m ? kBlue : kText, fontSize: 12, fontWeight: FontWeight.w500))))))).toList()),
            const SizedBox(height: 16),
            SizedBox(width: double.infinity,
              child: ElevatedButton(onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: kOrange, foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14)),
                child: const Text('Konfirmasi Booking →'))),
          ]))),
          const SizedBox(width: 20),
          // Konselor Tersedia
          Expanded(child: _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('👨‍⚕️ Konselor Tersedia',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 16),
            _KonselorItem('RW', 'Dr. Rina Wahyuni, M.Psi', 'Psikolog Klinis • FILKOM UB',
              [['Akademik', kBlue], ['Mental Health', kGreen]], '4.9 • 120 sesi • Selasa & Kamis',
              const Color(0xFF3f51b5), isActive: true),
            _KonselorItem('AF', 'Ahmad Fauzan, M.Psi', 'Konselor Karir • FILKOM UB',
              [['Karir', kAmber], ['Personal', kGray]], '4.7 • 95 sesi • Senin & Rabu',
              const Color(0xFFf59e0b)),
            _KonselorItem('SN', 'Siti Nur Aini, M.Psi', 'Psikolog Pendidikan • FILKOM UB',
              [['Sosial', const Color(0xFFec4899)]], '4.8 • 108 sesi • Jumat',
              const Color(0xFFef4444)),
            _KonselorItem('BP', 'Budi Prasetyo, S.Psi', 'Konselor',
              [], 'Senin, Kamis, Sabtu', const Color(0xFF6b7280)),
          ]))),
        ]),
        const SizedBox(height: 20),
        // Riwayat
        _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('📋 Riwayat Bimbingan Konseling',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 12),
          SingleChildScrollView(scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(kGrayLight),
              columns: const [
                DataColumn(label: Text('No',       style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12))),
                DataColumn(label: Text('Tanggal',  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12))),
                DataColumn(label: Text('Konselor', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12))),
                DataColumn(label: Text('Jenis',    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12))),
                DataColumn(label: Text('Topik',    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12))),
                DataColumn(label: Text('Mode',     style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12))),
                DataColumn(label: Text('Status',   style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12))),
              ],
              rows: const [
                DataRow(cells: [
                  DataCell(Text('1')),
                  DataCell(Text('15 Mei 2025')),
                  DataCell(Text('Dr. Rina Wahyuni')),
                  DataCell(Text('Akademik')),
                  DataCell(Text('Manajemen Waktu')),
                  DataCell(Text('Tatap Muka')),
                  DataCell(Text('Dijadwalkan', style: TextStyle(color: kOrange, fontWeight: FontWeight.w600))),
                ]),
                DataRow(cells: [
                  DataCell(Text('2')),
                  DataCell(Text('28 Apr 2025')),
                  DataCell(Text('Ahmad Fauzan')),
                  DataCell(Text('Karir')),
                  DataCell(Text('Rencana Magang')),
                  DataCell(Text('Online')),
                  DataCell(Text('Selesai', style: TextStyle(color: Color(0xFF16a34a), fontWeight: FontWeight.w600))),
                ]),
                DataRow(cells: [
                  DataCell(Text('3')),
                  DataCell(Text('10 Apr 2025')),
                  DataCell(Text('Dr. Rina Wahyuni')),
                  DataCell(Text('Akademik')),
                  DataCell(Text('Persiapan Skripsi')),
                  DataCell(Text('Tatap Muka')),
                  DataCell(Text('Selesai', style: TextStyle(color: Color(0xFF16a34a), fontWeight: FontWeight.w600))),
                ]),
              ],
            )),
        ])),
      ]),
    );
  }

  Widget _formField(String label, String value) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600,
        color: kTextMuted, letterSpacing: 0.5)),
      const SizedBox(height: 4),
      Container(width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: kBorder), borderRadius: BorderRadius.circular(8)),
        child: Text(value, style: const TextStyle(fontSize: 13))),
    ]);
  }
}

class _KStat extends StatelessWidget {
  final String value, label;
  final Color color;
  const _KStat(this.value, this.label, {this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
      child: Column(children: [
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: Color(0xB3ffffff), fontSize: 10)),
      ]),
    );
  }
}

class _KonselorItem extends StatelessWidget {
  final String initials, name, role, rating;
  final List<List<dynamic>> tags;
  final Color avatarColor;
  final bool isActive;

  const _KonselorItem(this.initials, this.name, this.role, this.tags, this.rating,
    this.avatarColor, {this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isActive ? kBlueLight : Colors.white,
        border: Border.all(color: isActive ? kBlue : kBorder),
        borderRadius: BorderRadius.circular(10)),
      child: Row(children: [
        Container(width: 40, height: 40,
          decoration: BoxDecoration(color: avatarColor, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13))),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          Text(role, style: const TextStyle(color: kTextMuted, fontSize: 11)),
          if (tags.isNotEmpty) ...[
            const SizedBox(height: 4),
            Wrap(spacing: 4, children: tags.map((t) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: (t[1] as Color).withOpacity(0.12),
                borderRadius: BorderRadius.circular(10)),
              child: Text(t[0] as String,
                style: TextStyle(color: t[1] as Color, fontSize: 10, fontWeight: FontWeight.w600)))).toList()),
          ],
          Text(rating, style: const TextStyle(fontSize: 10, color: kTextMuted)),
        ])),
        ElevatedButton(onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: isActive ? kOrange : Colors.white,
            foregroundColor: isActive ? Colors.white : kText,
            side: isActive ? null : const BorderSide(color: kBorder),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
          child: const Text('Pilih →', style: TextStyle(fontSize: 12))),
      ]),
    );
  }
}

// ============================================================
// PLACEHOLDER PAGE
// ============================================================
class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(Icons.construction_rounded, size: 64, color: kGray),
      const SizedBox(height: 16),
      Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text('Halaman $title sedang dalam pengembangan.',
        style: const TextStyle(color: kTextMuted)),
    ]));
  }
}

// ============================================================
// SHARED WIDGETS
// ============================================================
class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 2))]),
      child: child,
    );
  }
}

class _PillBadge extends StatelessWidget {
  final String label;
  final Color color;
  const _PillBadge(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}
