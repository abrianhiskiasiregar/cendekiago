import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';
import '../widgets/bottom_nav.dart';
import 'ai_tutor_screen.dart';
import 'offline_screen.dart';
import 'quiz_screen.dart';
import 'video_screen.dart';
import 'forum_screen.dart';
import 'kurikulum_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _animController;

  final List<Widget> _screens = const [
    _HomeBody(),
    VideoScreen(),
    AiTutorScreen(),
    ForumScreen(),
    KurikulumScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _screens[_currentIndex],
      ),
      bottomNavigationBar: CendekiaBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.bgGradient),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildProfileCard(context),
            const SizedBox(height: 16),
            _buildStatsRow(),
            const SizedBox(height: 20),
            _buildSectionTitle('Mata Pelajaran Aktif'),
            const SizedBox(height: 12),
            _buildSubjectGrid(context),
            const SizedBox(height: 20),
            _buildSectionTitle('Akses Cepat'),
            const SizedBox(height: 12),
            _buildQuickAccess(context),
            const SizedBox(height: 20),
            _buildDailyTarget(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Selamat Pagi! 👋',
                style: GoogleFonts.poppins(
                    fontSize: 13, color: AppColors.textSecondary)),
            Text('Widyana Putri',
                style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white)),
          ],
        ),
        Row(
          children: [
            _buildOfflineBadge(),
            const SizedBox(width: 10),
            _buildAvatar(),
          ],
        ),
      ],
    );
  }

  Widget _buildOfflineBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.neonGreen.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.neonGreen.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.neonGreen,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text('Offline Ready',
              style: GoogleFonts.poppins(
                  fontSize: 10,
                  color: AppColors.neonGreen,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [AppColors.neonBlue, AppColors.neonCyan],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonCyan.withOpacity(0.3),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: const Icon(Icons.person, color: Colors.white, size: 22),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1565FF), Color(0xFF00B4D8), Color(0xFF00E5FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonBlue.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Learning Progress',
                  style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.white70,
                      fontWeight: FontWeight.w500)),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('Kelas 11 IPA',
                    style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text('87%',
              style: GoogleFonts.poppins(
                  fontSize: 42,
                  fontWeight: FontWeight.w800,
                  color: Colors.white)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.87,
              backgroundColor: Colors.white.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 8),
          Text('Target hari ini: 3 dari 5 pelajaran selesai',
              style: GoogleFonts.poppins(fontSize: 11, color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _buildStatCard(
            '24', 'Modul DL', Icons.download_rounded, AppColors.neonCyan),
        const SizedBox(width: 12),
        _buildStatCard(
            '87%', 'Progress', Icons.trending_up_rounded, AppColors.neonGreen),
        const SizedBox(width: 12),
        _buildStatCard('24', 'Hari Aktif', Icons.local_fire_department_rounded,
            AppColors.warning),
      ],
    );
  }

  Widget _buildStatCard(
      String value, String label, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 8),
            Text(value,
                style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white)),
            Text(label,
                style: GoogleFonts.poppins(
                    fontSize: 10, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white)),
        Text('Lihat Semua',
            style:
                GoogleFonts.poppins(fontSize: 12, color: AppColors.neonCyan)),
      ],
    );
  }

  Widget _buildSubjectGrid(BuildContext context) {
    final subjects = [
      {
        'name': 'Matematika',
        'icon': Icons.calculate_rounded,
        'progress': 0.75,
        'color': AppColors.neonBlue
      },
      {
        'name': 'Bhs. Indonesia',
        'icon': Icons.menu_book_rounded,
        'progress': 0.60,
        'color': AppColors.neonGreen
      },
      {
        'name': 'IPA',
        'icon': Icons.science_rounded,
        'progress': 0.45,
        'color': AppColors.accentPurple
      },
      {
        'name': 'IPS',
        'icon': Icons.public_rounded,
        'progress': 0.80,
        'color': AppColors.warning
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.5,
      ),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        final s = subjects[index];
        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const OfflineLearningScreen()),
          ),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: (s['color'] as Color).withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: (s['color'] as Color).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(s['icon'] as IconData,
                      color: s['color'] as Color, size: 20),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s['name'] as String,
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white)),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: s['progress'] as double,
                        backgroundColor:
                            (s['color'] as Color).withOpacity(0.15),
                        valueColor:
                            AlwaysStoppedAnimation<Color>(s['color'] as Color),
                        minHeight: 4,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text('${((s['progress'] as double) * 100).toInt()}%',
                        style: GoogleFonts.poppins(
                            fontSize: 10, color: AppColors.textSecondary)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuickAccess(BuildContext context) {
    final actions = [
      {
        'label': 'AI Tutor',
        'icon': Icons.smart_toy_rounded,
        'color': AppColors.neonCyan,
        'screen': const AiTutorScreen()
      },
      {
        'label': 'Belajar Offline',
        'icon': Icons.download_done_rounded,
        'color': AppColors.neonGreen,
        'screen': const OfflineLearningScreen()
      },
      {
        'label': 'Kuis Interaktif',
        'icon': Icons.quiz_rounded,
        'color': AppColors.accentPurple,
        'screen': const QuizScreen()
      },
    ];

    return Row(
      children: actions.map((a) {
        return Expanded(
          child: GestureDetector(
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => a['screen'] as Widget)),
            child: Container(
              margin: EdgeInsets.only(right: a == actions.last ? 0 : 10),
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: (a['color'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
                border:
                    Border.all(color: (a['color'] as Color).withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Icon(a['icon'] as IconData,
                      color: a['color'] as Color, size: 26),
                  const SizedBox(height: 6),
                  Text(a['label'] as String,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDailyTarget() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.flag_rounded,
                  color: AppColors.neonCyan, size: 20),
              const SizedBox(width: 8),
              Text('Target Belajar Hari Ini',
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white)),
            ],
          ),
          const SizedBox(height: 14),
          _buildTargetItem('Selesaikan Bab 3 Integral', true),
          _buildTargetItem('Latihan 10 Soal Matematika', true),
          _buildTargetItem('Tonton Video IPA', false),
          _buildTargetItem('Ikuti Forum Diskusi', false),
        ],
      ),
    );
  }

  Widget _buildTargetItem(String text, bool done) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done
                  ? AppColors.neonGreen.withOpacity(0.2)
                  : AppColors.divider,
              border: Border.all(
                color: done ? AppColors.neonGreen : AppColors.textMuted,
                width: 1.5,
              ),
            ),
            child: done
                ? const Icon(Icons.check, color: AppColors.neonGreen, size: 12)
                : null,
          ),
          const SizedBox(width: 10),
          Text(text,
              style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: done ? Colors.white : AppColors.textSecondary,
                  decoration: done ? TextDecoration.lineThrough : null,
                  decorationColor: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
