import 'package:flutter/material.dart';
import 'obs_login_screen.dart';
import 'guest_home_screen.dart';
import 'dart:io';
import 'theme/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const UniApp());
  HttpOverrides.global = MyHttpOverrides();
}

class UniApp extends StatelessWidget {
  const UniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Üniversite App',
            theme: themeProvider.lightTheme,
            darkTheme: themeProvider.darkTheme,
            themeMode: themeProvider.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,
            home: const GirisEkrani(),
          );
        },
      ),
    );
  }
}

class GirisEkrani extends StatelessWidget {
  const GirisEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Arka planı Container vereceği için burayı şeffaf yapıyoruz
      backgroundColor: Colors.transparent,

      // TÜM EKRANI KAPLAYAN GRADIENT CONTAINER
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF262f59), // Koyu Lacivert (Sol Üst)
              Color(0xFF2596be), // Açık Mavi / Cyan (Sağ Alt)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. İKON
              // Arkasında hafif bir parlama efekti oluşturduk
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.1), // Çok hafif beyaz hale
                ),
                child: const Icon(
                  Icons.school_rounded,
                  size: 100,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 30),

              // 2. YAZILAR
              const Text(
                "Malatya",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1,
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
              const Text(
                "Turgut Özal Üniversitesi",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26, // Biraz küçülttük mobilde taşmasın diye
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Hoş Geldiniz",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(height: 60),

              // 3. OBS GİRİŞ BUTONU
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ObsLoginScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(
                    0xFF262f59,
                  ), // Yazı rengi lacivert
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 16,
                  ),
                  elevation: 8, // Gölgeyi artırdık
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "OBS ile Giriş Yap",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 20),

              // 4. MİSAFİR BUTONU
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const GuestHomeScreen(),
                    ),
                  );
                },
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white30, width: 1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Misafir Olarak Devam Et",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                ),
              ),

              // En alta küçük bir footer (Sürüm no veya copyright)
              const SizedBox(height: 40),
              const Text(
                "v1.0.0",
                style: TextStyle(color: Colors.white24, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// BU SINIFI MAIN.DART DOSYASININ EN ALTINA YAPIŞTIR
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
