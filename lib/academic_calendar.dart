import 'package:flutter/material.dart';
import 'pdf_viewer_screen.dart';

class AcademicCalendarScreen extends StatelessWidget {
  const AcademicCalendarScreen({super.key});

  // PDF Açma Fonksiyonu
  void _openPdf(BuildContext context, String title, String assetPath) {
    if (assetPath.isEmpty) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PdfViewerScreen(title: title, assetPath: assetPath),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Akademik Takvim',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,

        // --- YENİ GRADIENT HEADER ---
        backgroundColor: Colors.transparent, // Şeffaf yapıyoruz
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF262f59), // Koyu Lacivert
                Color(0xFF2596be), // Açık Mavi (Vurgu)
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        child: SingleChildScrollView(
          // Taşan içerik olursa kaydırılabilsin
          child: Column(
            children: [
              const SizedBox(height: 10),
              // 1. BUTON - ÖNLİSANS
              _buildButton(
                context,
                'ÖNLİSANS-LİSANS',
                'assets/pdfs/2025-2026_onlisans-lisans_akademik_takvimi.pdf',
              ),
              const SizedBox(height: 20),
              // 2. BUTON - TIP
              _buildButton(
                context,
                'TIP FAKÜLTESİ',
                'assets/pdfs/2025-2026_tip-fakultesi_akademik-takvimi.pdf',
              ),
              const SizedBox(height: 20),
              // 3. BUTON - LİSANSÜSTÜ
              _buildButton(
                context,
                'LİSANSÜSTÜ',
                'assets/pdfs/2025-2026_lisans-ustu_akademik-takvimi.pdf',
              ),
              const SizedBox(height: 20),
              // 4. BUTON - YABANCI DİLLER
              _buildButton(
                context,
                'YABANCI DİLLER',
                'assets/pdfs/2025-2026_yabanci_diller_yuksekokulu_akademik-takvimi.pdf',
              ),
              const SizedBox(height: 40), // Alt boşluk
            ],
          ),
        ),
      ),
    );
  }

  // --- MODERN KART TASARIMI ---
  Widget _buildButton(BuildContext context, String label, String assetPath) {
    return Container(
      width: double.infinity,
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF262f59).withOpacity(0.08),
            offset: const Offset(0, 4),
            blurRadius: 12,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            _openPdf(context, label, assetPath);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                // İKON KUTUSU
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.picture_as_pdf_rounded,
                    color: Colors.redAccent,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 16),
                // YAZI
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          color: Color(0xFF262f59),
                          fontWeight: FontWeight.bold,
                          fontSize:
                              15, // Mobilde taşmaması için biraz küçülttüm
                          letterSpacing: 0.3,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // OK İŞARETİ
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[100],
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.grey,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
