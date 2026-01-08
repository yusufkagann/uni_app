import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'home_screen.dart';

class ObsLoginScreen extends StatefulWidget {
  const ObsLoginScreen({super.key});

  @override
  State<ObsLoginScreen> createState() => _ObsLoginScreenState();
}

class _ObsLoginScreenState extends State<ObsLoginScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  // 1. BAŞLANGIÇ LİNKİ
  final String loginUrl = "https://obs.ozal.edu.tr/";

  // 2. HEDEF KONTROLÜ
  final String successIndicator = "oibs/std/index.aspx";

  @override
  void initState() {
    super.initState();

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
  }

  // URL KONTROL MEKANİZMASI
  void _checkLoginSuccess(String url) {
    if (url.contains(successIndicator)) {
      _goToHome();
    }
  }

  // Ana Sayfaya Geçiş
  void _goToHome() {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Giriş Başarılı! Hoş Geldiniz."),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("OBS Girişi"),
        foregroundColor: Colors.white, // Yazı ve ikon beyaz
        // --- BURASI DEĞİŞTİ: TEK VE MAT RENK ---
        backgroundColor: const Color(0xFF141c2e),
        elevation: 0, // Düz görünüm için gölgeyi kaldırdık (isteğe bağlı)
      ),

      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(
              // Yüklenme çubuğunu da o renge uyumlu (veya zıt) yapabiliriz.
              // Şimdilik dikkat çeksin diye açık mavi bıraktım.
              child: CircularProgressIndicator(color: Color(0xFF2596be)),
            ),
        ],
      ),
    );
  }
}
