import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';

class OfflineLearningScreen extends StatefulWidget {
  const OfflineLearningScreen({super.key});
  @override
  State<OfflineLearningScreen> createState() => _OfflineLearningScreenState();
}

class _OfflineLearningScreenState extends State<OfflineLearningScreen> {
  final List<Map<String, dynamic>> _modules = [
    {'name': 'Matematika', 'sub': 'Bab 3: Integral', 'size': '12 MB', 'progress': 1.0, 'status': 'downloaded', 'color': AppColors.neonBlue},
    {'name': 'Biologi', 'sub': 'Bab 5: Mikrobiotik', 'size': '8 MB', 'progress': 1.0, 'status': 'downloaded', 'color': AppColors.neonGreen},
    {'name': 'Fisika', 'sub': 'Bab 2: Gelombang', 'size': '15 MB', 'progress': 0.65, 'status': 'downloading', 'color': AppColors.accentPurple},
    {'name': 'Kimia', 'sub': 'Bab 4: Asam Basa', 'size': '10 MB', 'progress': 0.0, 'status': 'available', 'color': AppColors.warning},
    {'name': 'IPS', 'sub': 'Bab 1: Geografi', 'size': '9 MB', 'progress': 0.0, 'status': 'available', 'color': Color(0xFFE91E63)},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.bgGradient),
      child: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _buildStorageCard(),
                  const SizedBox(height: 20),
                  _buildOfflineStatusCard(),
                  const SizedBox(height: 20),
                  Text('Pelajaran Tersimpan',
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white)),
                  const SizedBox(height: 12),
                  ..._modules.map(_buildModuleCard),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Text('Offline Learning',
              style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.neonGreen.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.neonGreen.withOpacity(0.4)),
            ),
            child: Row(
              children: [
                const Icon(Icons.wifi_off_rounded,
                    color: AppColors.neonGreen, size: 12),
                const SizedBox(width: 4),
                Text('Offline Ready',
                    style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: AppColors.neonGreen,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStorageCard() {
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Penyimpanan',
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white)),
              Text('2.4 GB / 16 GB',
                  style: GoogleFonts.poppins(
                      fontSize: 12, color: AppColors.textSecondary)),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: 0.15,
              backgroundColor: AppColors.divider,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.neonCyan),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStorageItem('Modul', '1.2 GB', AppColors.neonBlue),
              const SizedBox(width: 16),
              _buildStorageItem('Video', '0.9 GB', AppColors.neonCyan),
              const SizedBox(width: 16),
              _buildStorageItem('Lainnya', '0.3 GB', AppColors.textMuted),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStorageItem(String label, String size, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: GoogleFonts.poppins(
                    fontSize: 10, color: AppColors.textSecondary)),
            Text(size,
                style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ],
    );
  }

  Widget _buildOfflineStatusCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.neonGreen.withOpacity(0.15),
            AppColors.neonCyan.withOpacity(0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.neonGreen.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.cloud_done_rounded,
              color: AppColors.neonGreen, size: 32),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Siap Belajar Offline',
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)),
                Text(
                    '24 modul tersedia • Sinkronisasi otomatis saat online',
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: AppColors.textSecondary)),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text('Sinkron',
                style: GoogleFonts.poppins(
                    fontSize: 12, color: AppColors.neonCyan)),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard(Map<String, dynamic> module) {
    final isDownloaded = module['status'] == 'downloaded';
    final isDownloading = module['status'] == 'downloading';
    final color = module['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isDownloaded
                      ? Icons.play_circle_rounded
                      : Icons.download_rounded,
                  color: color,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(module['name'] as String,
                        style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white)),
                    Text(module['sub'] as String,
                        style: GoogleFonts.poppins(
                            fontSize: 11, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (isDownloaded)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.neonGreen.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text('Tersedia',
                          style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: AppColors.neonGreen,
                              fontWeight: FontWeight.w600)),
                    )
                  else
                    GestureDetector(
                      onTap: () {
                        setState(() => module['status'] = 'downloading');
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: color.withOpacity(0.3)),
                        ),
                        child: Text(
                          isDownloading ? 'Mengunduh...' : 'Unduh',
                          style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: color,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  const SizedBox(height: 4),
                  Text(module['size'] as String,
                      style: GoogleFonts.poppins(
                          fontSize: 10, color: AppColors.textMuted)),
                ],
              ),
            ],
          ),
          if (isDownloading) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: module['progress'] as double,
                backgroundColor: color.withOpacity(0.15),
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 4,
              ),
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${((module['progress'] as double) * 100).toInt()}%',
                style: GoogleFonts.poppins(
                    fontSize: 10, color: AppColors.textSecondary),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
