import 'package:flutter/material.dart';
import 'home_screen.dart';

class ObsLoginScreen extends StatefulWidget {
  const ObsLoginScreen({super.key});

  @override
  State<ObsLoginScreen> createState() => _ObsLoginScreenState();
}

class _ObsLoginScreenState extends State<ObsLoginScreen> {
  // WebView controller'ı şimdilik kapattık (bypass için)
  // late final WebViewController _controller;

  // bool _isLoading = true; // Buna da gerek kalmadı

  // 1. BAŞLANGIÇ LİNKİ
  final String loginUrl = "https://obs.ozal.edu.tr/";

  // 2. HEDEF KONTROLÜ
  final String successIndicator = "oibs/std/index.aspx";

  @override
  void initState() {
    super.initState();

    // --- GELİŞTİRME MODU: DİREKT GEÇİŞ ---
    // WebView yüklemek yerine doğrudan _goToHome fonksiyonunu çağırıyoruz.
    // context'in hazır olması için ufak bir gecikme ekledim.
    Future.delayed(const Duration(milliseconds: 100), () {
      _goToHome();
    });

    /* --- ORİJİNAL KOD (CANLIYA ALIRKEN BURAYI AÇARSIN) ---
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
            _checkLoginSuccess(url);
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
            _checkLoginSuccess(url);
          },
          onUrlChange: (UrlChange change) {
            if (change.url != null) {
              _checkLoginSuccess(change.url!);
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(loginUrl));
    */
  }

  // Ana Sayfaya Geçiş
  void _goToHome() {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );

    // Geliştirme aşamasında olduğumuzu belirten farklı bir mesaj gösterelim
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Geliştirici Modu: Otomatik Giriş Yapıldı."),
        backgroundColor: Colors.blueGrey,
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Giriş Yapılıyor..."), // Başlığı değiştirdim
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF141c2e),
        elevation: 0,
      ),
      body: const Center(
        // WebView yerine sadece dönen bir çember ve yazı koydum
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFF2596be)),
            SizedBox(height: 20),
            Text("OBS atlanıyor, lütfen bekleyin..."),
          ],
        ),
      ),
    );
  }
}
