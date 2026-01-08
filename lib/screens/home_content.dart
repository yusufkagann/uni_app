import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as parser;

import '../widgets/quick_menu_button.dart';
import 'department_selection_screen.dart';
import 'website_view_screen.dart';
import '../academic_calendar.dart';
import '../pdf_viewer_screen.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  List<Map<String, String>> newsList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchNewsFromWebsite();
  }

  Future<void> _fetchNewsFromWebsite() async {
    try {
      final response = await http.get(Uri.parse('https://www.ozal.edu.tr/tr/'));

      if (response.statusCode == 200) {
        var document = parser.parse(response.body);

        // 🎯 GÜNCELLEME: Senin bulduğun 'swiper-slide' sınıfını kullanıyoruz
        var slides = document.querySelectorAll('.swiper-slide');

        List<Map<String, String>> fetchedNews = [];

        for (var slide in slides) {
          var imgElement = slide.querySelector('img');
          String? imageUrl = imgElement?.attributes['src'];

          // Başlık resmin 'alt' etiketinde veya slider içindeki caption'da olabilir
          String? title =
              imgElement?.attributes['alt'] ??
              slide.querySelector('.caption')?.text.trim();

          if (imageUrl != null && imageUrl.isNotEmpty) {
            // URL eksikse site adresini başına ekle
            if (!imageUrl.startsWith('http')) {
              imageUrl = 'https://www.ozal.edu.tr$imageUrl';
            }

            // Başlık hala yoksa varsayılan metin koy
            if (title == null || title.isEmpty) {
              title = "Güncel Duyuru";
            }

            fetchedNews.add({"title": title, "image": imageUrl});
          }
        }

        if (fetchedNews.isEmpty) {
          _loadDummyData();
        } else {
          setState(() {
            // İlk 5 güncel haberi alıyoruz
            newsList = fetchedNews.take(5).toList();
            isLoading = false;
          });
        }
      } else {
        _loadDummyData();
      }
    } catch (e) {
      debugPrint("Haber çekme hatası: $e");
      _loadDummyData();
    }
  }

  void _loadDummyData() {
    setState(() {
      newsList = [
        {
          "title": "2024-2025 Akademik Yılı Açılışı",
          "image":
              "https://images.unsplash.com/photo-1523050854058-8df90110c9f1?q=80&w=1000",
        },
        {
          "title": "Yemekhane Bursu Hakkında",
          "image":
              "https://images.unsplash.com/photo-1555244162-803834f70033?q=80&w=1000",
        },
      ];
      isLoading = false;
    });
  }

  void _openPdfAsset(BuildContext context, String title, String assetPath) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PdfViewerScreen(title: title, assetPath: assetPath),
      ),
    );
  }

  void _openUrlInApp(BuildContext context, String title, String url) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WebsiteViewScreen(title: title, url: url),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          ClipPath(
            clipper: _HeaderClipper(),
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF262f59), Color(0xFF2596be)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.fromLTRB(24, 28, 20, 32),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Merhaba, Yusuf 👋',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Bugün nasılsın?',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white30),
                    ),
                    child: const Icon(
                      Icons.notifications_none_outlined,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // İçerik
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  _buildNewsSlider(context),
                  const SizedBox(height: 10),
                  _buildGridMenu(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsSlider(BuildContext context) {
    if (isLoading) {
      return const SizedBox(
        height: 180,
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF262f59)),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 5),
          child: Text(
            "Duyurular & Haberler",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF262f59),
            ),
          ),
        ),
        CarouselSlider(
          options: CarouselOptions(
            height: 180.0,
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
          ),
          items: newsList.map((news) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: DecorationImage(
                      image: NetworkImage(news['image']!),
                      fit: BoxFit.cover,
                      onError: (exception, stackTrace) {},
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 5,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(15),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      news['title']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildGridMenu(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: GridView(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 10, bottom: 20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 18,
          mainAxisSpacing: 18,
          childAspectRatio: 1.1,
        ),
        children: [
          QuickMenuButton(
            label: 'Akademik Takvim',
            iconData: Icons.calendar_month_outlined,
            color: const Color(0xFFffe082),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AcademicCalendarScreen(),
              ),
            ),
          ),
          QuickMenuButton(
            label: 'Yemek Listesi',
            iconData: Icons.restaurant_menu,
            color: const Color(0xFF81d4fa),
            onTap: () => _openPdfAsset(
              context,
              'Yemek Listesi',
              'assets/pdfs/2025_aralik-ayi_yemek_listesi.pdf',
            ),
          ),
          QuickMenuButton(
            label: 'Ders Programı',
            iconData: Icons.schedule,
            color: Colors.orangeAccent,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DepartmentSelectionScreen(),
              ),
            ),
          ),
          QuickMenuButton(
            label: 'Ring/Ulaşım',
            iconData: Icons.directions_bus_filled_outlined,
            color: Colors.green,
            onTap: () {},
          ),
          QuickMenuButton(
            label: 'Notlar/OBS',
            iconData: Icons.school_outlined,
            color: const Color(0xFF262f59),
            onTap: () => _openUrlInApp(
              context,
              'Notlar/OBS',
              'https://obs.ozal.edu.tr/oibs/',
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderClipper extends CustomClipper<Path> {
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
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
