import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});
  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  bool _hematKuota = true;
  String _selectedQuality = '480p';

  final List<Map<String, dynamic>> _videos = [
    {'title': 'Hukum Newton I & II', 'subject': 'Fisika', 'duration': '12 mnt', 'size': '32 MB', 'offline': true, 'color': AppColors.neonBlue},
    {'title': 'Sel & Organel', 'subject': 'Biologi', 'duration': '08 mnt', 'size': '21 MB', 'offline': true, 'color': AppColors.neonGreen},
    {'title': 'Integral Parsial', 'subject': 'Matematika', 'duration': '15 mnt', 'size': '42 MB', 'offline': false, 'color': AppColors.accentPurple},
    {'title': 'Reaksi Kimia Dasar', 'subject': 'Kimia', 'duration': '10 mnt', 'size': '28 MB', 'offline': false, 'color': AppColors.warning},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.bgGradient),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _buildVideoPlayer(),
                  const SizedBox(height: 16),
                  _buildControls(),
                  const SizedBox(height: 20),
                  _buildSectionTitle('Rekomendasi Video'),
                  const SizedBox(height: 12),
                  ..._videos.map(_buildVideoCard),
                ],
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Video Pembelajaran',
              style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.divider),
              ),
              child: Row(
                children: [
                  const Icon(Icons.filter_list_rounded,
                      color: AppColors.neonCyan, size: 14),
                  const SizedBox(width: 4),
                  Text('Filter',
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: AppColors.neonCyan)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.divider),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Container(
              color: const Color(0xFF050E1A),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [AppColors.neonBlue, AppColors.neonCyan],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.neonCyan.withOpacity(0.5),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.play_arrow_rounded,
                          color: Colors.white, size: 32),
                    ),
                    const SizedBox(height: 10),
                    Text('Hukum Newton I & II',
                        style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.white,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ),
          ),
          if (_hematKuota)
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.neonGreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border:
                      Border.all(color: AppColors.neonGreen.withOpacity(0.5)),
                ),
                child: Text('Hemat Kuota',
                    style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: AppColors.neonGreen,
                        fontWeight: FontWeight.w600)),
              ),
            ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.8),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
              ),
              child: Column(
                children: [
                  SliderTheme(
                    data: SliderThemeData(
                      trackHeight: 3,
                      thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 6),
                      overlayShape: const RoundSliderOverlayShape(
                          overlayRadius: 12),
                      activeTrackColor: AppColors.neonCyan,
                      inactiveTrackColor: Colors.white24,
                      thumbColor: AppColors.neonCyan,
                      overlayColor: AppColors.neonCyan.withOpacity(0.2),
                    ),
                    child: Slider(
                      value: 0.35,
                      onChanged: (_) {},
                    ),
                  ),
                  Row(
                    children: [
                      Text('4:12',
                          style: GoogleFonts.poppins(
                              fontSize: 11, color: Colors.white70)),
                      const Spacer(),
                      Text('12:00',
                          style: GoogleFonts.poppins(
                              fontSize: 11, color: Colors.white70)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Mode Hemat Kuota',
                  style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.white,
                      fontWeight: FontWeight.w500)),
              Switch(
                value: _hematKuota,
                onChanged: (v) => setState(() => _hematKuota = v),
                activeColor: AppColors.neonCyan,
                activeTrackColor: AppColors.neonCyan.withOpacity(0.3),
                inactiveThumbColor: AppColors.textMuted,
                inactiveTrackColor: AppColors.divider,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: ['240p', '480p', '720p'].map((q) {
              final selected = _selectedQuality == q;
              return GestureDetector(
                onTap: () => setState(() => _selectedQuality = q),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.neonCyan.withOpacity(0.15)
                        : AppColors.cardBg2,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: selected
                            ? AppColors.neonCyan
                            : AppColors.divider),
                  ),
                  child: Text(q,
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          color:
                              selected ? AppColors.neonCyan : AppColors.textSecondary,
                          fontWeight: selected
                              ? FontWeight.w600
                              : FontWeight.w400)),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildActionBtn(
                    'Unduh Video',
                    Icons.download_rounded,
                    AppColors.neonGreen),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildActionBtn(
                    'Subtitle',
                    Icons.subtitles_rounded,
                    AppColors.neonBlue),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionBtn(String label, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 6),
            Text(label,
                style: GoogleFonts.poppins(
                    fontSize: 12, color: color, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title,
        style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white));
  }

  Widget _buildVideoCard(Map<String, dynamic> video) {
    final color = video['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.play_circle_rounded, color: color, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(video['title'] as String,
                    style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white)),
                const SizedBox(height: 2),
                Text('${video['subject']} • ${video['duration']}',
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: AppColors.textSecondary)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (video['offline'] as bool)
                const Icon(Icons.download_done_rounded,
                    color: AppColors.neonGreen, size: 18)
              else
                GestureDetector(
                  onTap: () {},
                  child: Icon(Icons.download_rounded, color: color, size: 18),
                ),
              const SizedBox(height: 4),
              Text(video['size'] as String,
                  style: GoogleFonts.poppins(
                      fontSize: 10, color: AppColors.textMuted)),
            ],
          ),
        ],
      ),
    );
  }
}
