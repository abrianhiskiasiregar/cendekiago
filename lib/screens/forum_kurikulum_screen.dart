import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';

// ==================== FORUM SCREEN ====================
class ForumScreen extends StatelessWidget {
  const ForumScreen({super.key});

  final List<Map<String, dynamic>> _posts = const [
    {
      'user': 'Seli R.',
      'initials': 'SR',
      'subject': 'Matematika',
      'color': AppColors.neonBlue,
      'time': '2 jam',
      'question': 'Ada yang bisa bantu jelaskan turunan trigonometri? Bingung di sin dan cos',
      'likes': 12,
      'replies': 5,
      'isTeacher': false,
    },
    {
      'user': 'Adrian S.',
      'initials': 'AS',
      'subject': 'Biologi',
      'color': AppColors.neonGreen,
      'time': '3 jam',
      'question': 'Rangkuman mitosis vs meiosis sudah aku upload ya! Semoga membantu teman-teman.',
      'likes': 47,
      'replies': 8,
      'isTeacher': false,
    },
    {
      'user': 'Bu Dewi - Guru',
      'initials': 'DK',
      'subject': 'Fisika',
      'color': AppColors.warning,
      'time': '5 jam',
      'question': 'Latihan soal kinematika sudah ada di forum. Yuk latihan bareng!',
      'likes': 63,
      'replies': 15,
      'isTeacher': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.bgGradient),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildCategoryFilter(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _posts.length,
                itemBuilder: (_, i) => _buildPostCard(_posts[i]),
              ),
            ),
            _buildAskButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Forum Pelajar',
              style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.neonBlue, AppColors.neonCyan],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.neonBlue.withOpacity(0.4),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.add_rounded, color: Colors.white, size: 14),
                const SizedBox(width: 4),
                Text('Tanya',
                    style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    final cats = ['Semua', 'Matematika', 'IPA', 'Bahasa', 'IPS'];
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: cats.length,
        itemBuilder: (_, i) => Container(
          margin: const EdgeInsets.only(right: 8),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: i == 0 ? AppColors.neonCyan.withOpacity(0.2) : AppColors.cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: i == 0 ? AppColors.neonCyan : AppColors.divider,
            ),
          ),
          child: Center(
            child: Text(cats[i],
                style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: i == 0 ? AppColors.neonCyan : AppColors.textSecondary,
                    fontWeight: i == 0 ? FontWeight.w600 : FontWeight.w400)),
          ),
        ),
      ),
    );
  }

  Widget _buildPostCard(Map<String, dynamic> post) {
    final color = post['color'] as Color;
    final isTeacher = post['isTeacher'] as bool;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withOpacity(0.2),
                  border: Border.all(color: color.withOpacity(0.4)),
                ),
                child: Center(
                  child: Text(post['initials'] as String,
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: color,
                          fontWeight: FontWeight.w700)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(post['user'] as String,
                            style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: Colors.white,
                                fontWeight: FontWeight.w600)),
                        if (isTeacher) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.warning.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text('Guru',
                                style: GoogleFonts.poppins(
                                    fontSize: 9,
                                    color: AppColors.warning,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ],
                    ),
                    Text('${post['time']} lalu',
                        style: GoogleFonts.poppins(
                            fontSize: 10, color: AppColors.textMuted)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(post['subject'] as String,
                    style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: color,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(post['question'] as String,
              style: GoogleFonts.poppins(
                  fontSize: 13, color: Colors.white, height: 1.5)),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildInteract(Icons.favorite_border_rounded,
                  '${post['likes']}', AppColors.textSecondary),
              const SizedBox(width: 16),
              _buildInteract(Icons.chat_bubble_outline_rounded,
                  '${post['replies']}', AppColors.textSecondary),
              const Spacer(),
              Text('Lihat',
                  style: GoogleFonts.poppins(
                      fontSize: 12, color: AppColors.neonCyan)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInteract(IconData icon, String count, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 4),
        Text(count,
            style: GoogleFonts.poppins(fontSize: 12, color: color)),
      ],
    );
  }

  Widget _buildAskButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.neonBlue, AppColors.neonCyan],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.neonBlue.withOpacity(0.4),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Center(
            child: Text('Ajukan Pertanyaan',
                style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w700)),
          ),
        ),
      ),
    );
  }
}

// ==================== KURIKULUM SCREEN ====================
class KurikulumScreen extends StatefulWidget {
  const KurikulumScreen({super.key});
  @override
  State<KurikulumScreen> createState() => _KurikulumScreenState();
}

class _KurikulumScreenState extends State<KurikulumScreen> {
  int _selectedLevel = 1;

  final List<Map<String, dynamic>> _subjects = [
    {'name': 'Matematika', 'icon': Icons.calculate_rounded, 'color': AppColors.neonBlue, 'progress': 0.68, 'topics': '24 Topik'},
    {'name': 'Biologi', 'icon': Icons.biotech_rounded, 'color': AppColors.neonGreen, 'progress': 0.45, 'topics': '18 Topik'},
    {'name': 'Fisika', 'icon': Icons.science_rounded, 'color': AppColors.accentPurple, 'progress': 0.55, 'topics': '20 Topik'},
    {'name': 'Bhs. Indonesia', 'icon': Icons.menu_book_rounded, 'color': Color(0xFFE91E63), 'progress': 0.72, 'topics': '16 Topik'},
    {'name': 'Kimia', 'icon': Icons.water_drop_rounded, 'color': AppColors.warning, 'progress': 0.38, 'topics': '22 Topik'},
    {'name': 'Sejarah', 'icon': Icons.history_edu_rounded, 'color': Color(0xFF00BCD4), 'progress': 0.60, 'topics': '14 Topik'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.bgGradient),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildLevelSelector(),
            _buildProgressBanner(),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.9,
                ),
                itemCount: _subjects.length,
                itemBuilder: (_, i) => _buildSubjectCard(_subjects[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.menu_book_rounded,
              color: AppColors.neonCyan, size: 22),
          const SizedBox(width: 10),
          Text('Kurikulum Nasional',
              style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildLevelSelector() {
    final levels = ['SMA', 'SMP', 'SD'];
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: levels.asMap().entries.map((e) {
          final selected = _selectedLevel == e.key;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedLevel = e.key),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  gradient: selected ? AppColors.primaryGradient : null,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: AppColors.neonBlue.withOpacity(0.3),
                            blurRadius: 8,
                          )
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(e.value,
                      style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: selected
                              ? Colors.white
                              : AppColors.textSecondary)),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildProgressBanner() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.neonBlue.withOpacity(0.2),
            AppColors.neonCyan.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.neonBlue.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.timeline_rounded,
              color: AppColors.neonCyan, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Progress Semester',
                    style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.white,
                        fontWeight: FontWeight.w600)),
                Text('Semester 1 • Tahun Ajaran 2024/2025',
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: AppColors.textSecondary)),
              ],
            ),
          ),
          ShaderMask(
            shaderCallback: (bounds) =>
                AppColors.primaryGradient.createShader(bounds),
            child: Text('60%',
                style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectCard(Map<String, dynamic> subject) {
    final color = subject['color'] as Color;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(subject['icon'] as IconData, color: color, size: 24),
          ),
          const SizedBox(height: 10),
          Text(subject['name'] as String,
              style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
          Text(subject['topics'] as String,
              style: GoogleFonts.poppins(
                  fontSize: 11, color: AppColors.textSecondary)),
          const Spacer(),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: subject['progress'] as double,
              backgroundColor: color.withOpacity(0.15),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
              '${((subject['progress'] as double) * 100).toInt()}% selesai',
              style: GoogleFonts.poppins(
                  fontSize: 10, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
