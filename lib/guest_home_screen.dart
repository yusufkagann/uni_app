import 'package:flutter/material.dart';
import 'academic_calendar.dart';
import 'pdf_viewer_screen.dart';
import 'campus_screen.dart';
import 'obs_login_screen.dart';

class GuestHomeScreen extends StatefulWidget {
  const GuestHomeScreen({super.key});

  @override
  State<GuestHomeScreen> createState() => _GuestHomeScreenState();
}

class _GuestHomeScreenState extends State<GuestHomeScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    const GuestHomeContent(), // 0: Ana Sayfa
    const CampusScreen(), // 1: Kampüs
    const GuestInfoScreen(), // 2: Giriş ve Bilgi Ekranı
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: _pages[_selectedIndex],

      // ALT MENÜ
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: const Color(0xFF2596be).withOpacity(0.2),
          labelTextStyle: MaterialStateProperty.all(
            const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ),
        child: NavigationBar(
          height: 70,
          backgroundColor: Colors.white,
          elevation: 2,
          selectedIndex: _selectedIndex,
          onDestinationSelected: (value) {
            setState(() {
              _selectedIndex = value;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: Color(0xFF262f59)),
              label: 'Ana Sayfa',
            ),
            NavigationDestination(
              icon: Icon(Icons.location_on_outlined),
              selectedIcon: Icon(Icons.location_on, color: Color(0xFF262f59)),
              label: 'Kampüs',
            ),
            NavigationDestination(
              icon: Icon(Icons.info_outline),
              selectedIcon: Icon(Icons.info, color: Color(0xFF262f59)),
              label: 'Hakkında',
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// 3. SEKME: MİSAFİR BİLGİ VE GİRİŞ EKRANI
// ---------------------------------------------------------
class GuestInfoScreen extends StatelessWidget {
  const GuestInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Hakkında"),
        centerTitle: true,
        // HEADER GRADIENT
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF262f59), Color(0xFF2596be)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.person_off_outlined,
                size: 80,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 20),
              const Text(
                "Misafir Modu",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF262f59),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Şu anda uygulamayı misafir olarak görüntülüyorsunuz. Ders programı, notlar ve diğer öğrenci özelliklerine erişmek için giriş yapmalısınız.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54, fontSize: 16),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ObsLoginScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.login_rounded),
                  label: const Text(
                    "OBS ile Giriş Yap",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF262f59),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// MİSAFİR ANA SAYFA İÇERİĞİ
// ---------------------------------------------------------
class GuestHomeContent extends StatefulWidget {
  const GuestHomeContent({super.key});

  @override
  State<GuestHomeContent> createState() => _GuestHomeContentState();
}

class _GuestHomeContentState extends State<GuestHomeContent> {
  void _openPdf(BuildContext context, String title, String assetPath) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PdfViewerScreen(title: title, assetPath: assetPath),
      ),
    );
  }

  void _showGuestAlert() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Bu özellik sadece kayıtlı öğrenciler içindir."),
        backgroundColor: Colors.orange,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER (Gradient)
          ClipPath(
            clipper: _GuestHeaderClipper(),
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF262f59), Color(0xFF2596be)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.only(
                left: 24,
                right: 20,
                top: 28,
                bottom: 32,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Merhaba, Misafir 👋',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Üniversitemizi keşfetmeye hazır mısın?',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // GRID MENÜ (Tüm butonlar burada toplandı)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: GridView(
                padding: const EdgeInsets.only(top: 10, bottom: 20),
                physics: const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 18,
                  childAspectRatio: 1.1,
                ),
                children: [
                  // 1. AKADEMİK TAKVİM
                  _QuickMenuButton(
                    label: 'Akademik Takvim',
                    iconData: Icons.calendar_month_outlined,
                    color: const Color(0xFFffe082),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AcademicCalendarScreen(),
                        ),
                      );
                    },
                  ),
                  // 2. YEMEK LİSTESİ
                  _QuickMenuButton(
                    label: 'Yemek Listesi',
                    iconData: Icons.restaurant_menu,
                    color: const Color(0xFF81d4fa),
                    onTap: () => _openPdf(
                      context,
                      'Yemek Listesi',
                      'assets/pdfs/2025-aralik_ayi_yemek_listesi.pdf',
                    ),
                  ),
                  // 3. DERS PROGRAMI (KİLİTLİ)
                  _QuickMenuButton(
                    label: 'Ders Programı',
                    iconData: Icons.lock_outline,
                    color: Colors.grey,
                    onTap: _showGuestAlert,
                  ),
                  // 4. KAMPÜS HARİTASI
                  _QuickMenuButton(
                    label: 'Kampüs Haritası',
                    iconData: Icons.map_outlined,
                    color: const Color(0xFFb39ddb),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CampusScreen(),
                        ),
                      );
                    },
                  ),
                  // 5. RİNG / ULAŞIM
                  _QuickMenuButton(
                    label: 'Ring/Ulaşım',
                    iconData: Icons.directions_bus_filled_outlined,
                    color: Colors.green,
                    onTap: () {},
                  ),
                  // 6. NOTLAR / OBS (KİLİTLİ)
                  _QuickMenuButton(
                    label: 'Notlar/OBS',
                    iconData: Icons.lock_outline,
                    color: Colors.grey,
                    onTap: _showGuestAlert,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GuestHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 32);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 28,
      size.width,
      size.height - 32,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(_GuestHeaderClipper oldClipper) => false;
}

class _QuickMenuButton extends StatelessWidget {
  final String label;
  final IconData iconData;
  final Color color;
  final VoidCallback onTap;

  const _QuickMenuButton({
    required this.label,
    required this.iconData,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(24),
      shadowColor: color.withOpacity(0.4),
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 55,
              width: 55,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(iconData, color: color, size: 30),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
