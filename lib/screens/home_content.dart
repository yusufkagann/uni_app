import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as parser;
import 'package:cached_network_image/cached_network_image.dart';

// --- SAYFA IMPORTLARI ---
import 'department_selection_screen.dart';
import 'website_view_screen.dart';
import '../academic_calendar.dart';
import '../pdf_viewer_screen.dart';
// Not: quick_menu_button.dart artık kullanılmadığı için silebilirsin ama dursun zararı yok.

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  List<Map<String, String>> newsList = [];
  bool isLoading = true;
  List<Map<String, String>> eventsList = [];
  bool isEventsLoading = true;

  final Map<String, String> _siteHeaders = {
    "User-Agent":
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36",
  };

  @override
  void initState() {
    super.initState();
    _fetchNewsFromWebsite();
    _fetchEventsFromWebsite();
  }

  // --- HABER ÇEKME FONKSİYONU (AYNI KALDI) ---
  Future<void> _fetchNewsFromWebsite() async {
    try {
      final response = await http
          .get(Uri.parse('https://www.ozal.edu.tr/tr/'), headers: _siteHeaders)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        var document = parser.parse(response.body);
        var slides = document.querySelectorAll(
          '.swiper-slide:not(.swiper-slide-duplicate)',
        );

        List<Map<String, String>> fetchedNews = [];
        Set<String> addedUrls = {};

        for (var slide in slides) {
          var linkElement = slide.querySelector('a');
          String linkUrl = linkElement?.attributes['href'] ?? "";

          var imgElement = slide.querySelector('img');
          String? imageUrl;

          if (imgElement != null) {
            String? srcSet = imgElement.attributes['srcset'];
            if (srcSet != null && srcSet.isNotEmpty) {
              List<String> sources = srcSet.split(",");
              if (sources.isNotEmpty) {
                String bestSource = sources.last.trim();
                imageUrl = bestSource.split(" ").first;
              }
            }
            if (imageUrl == null || imageUrl.isEmpty) {
              imageUrl = imgElement.attributes['data-src'];
            }
            if (imageUrl == null || imageUrl.isEmpty) {
              imageUrl = imgElement.attributes['src'];
            }
          }

          if (linkUrl.isNotEmpty && addedUrls.contains(linkUrl)) continue;

          if (imageUrl != null && imageUrl.isNotEmpty) {
            imageUrl = imageUrl.trim().replaceAll(" ", "%20");

            if (!imageUrl.startsWith('http')) {
              if (imageUrl.startsWith('/')) {
                imageUrl = 'https://www.ozal.edu.tr$imageUrl';
              } else {
                imageUrl = 'https://www.ozal.edu.tr/$imageUrl';
              }
            }

            if (linkUrl.isNotEmpty &&
                !linkUrl.startsWith('http') &&
                linkUrl != "#") {
              if (linkUrl.startsWith('/')) {
                linkUrl = 'https://www.ozal.edu.tr$linkUrl';
              } else {
                linkUrl = 'https://www.ozal.edu.tr/$linkUrl';
              }
            }

            String optimizedUrl =
                "https://wsrv.nl/?url=$imageUrl&w=800&q=75&output=webp";

            fetchedNews.add({"image": optimizedUrl, "url": linkUrl});

            addedUrls.add(linkUrl);
          }
        }

        if (fetchedNews.isEmpty) {
          _loadDummyData();
        } else {
          if (!mounted) return;
          setState(() {
            newsList = fetchedNews.take(12).toList();
            isLoading = false;
          });
        }
      } else {
        _loadDummyData();
      }
    } catch (e) {
      debugPrint("Hata: $e");
      _loadDummyData();
    }
  }

  void _loadDummyData() {
    if (!mounted) return;
    setState(() {
      newsList = [
        {
          "image":
              "https://upload.wikimedia.org/wikipedia/tr/6/69/Malatya_Turgut_%C3%96zal_%C3%9Cniversitesi_logosu.png",
          "url": "",
        },
      ];
      isLoading = false;
    });
  }

  // --- ETKİNLİK ÇEKME FONKSİYONU ---
  Future<void> _fetchEventsFromWebsite() async {
    try {
      final response = await http
          .get(Uri.parse('https://www.ozal.edu.tr/tr/'), headers: _siteHeaders)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        var document = parser.parse(response.body);
        var activitySlider = document.querySelector('#activity_slider');

        if (activitySlider != null) {
          var slides = activitySlider.querySelectorAll(
            '.swiper-slide:not(.swiper-slide-duplicate)',
          );

          List<Map<String, String>> fetchedEvents = [];
          Set<String> addedUrls = {};

          for (var slide in slides) {
            var linkElement = slide.querySelector('a');
            String linkUrl = linkElement?.attributes['href'] ?? "";

            var imgElement = slide.querySelector('img');
            String? imageUrl = imgElement?.attributes['src'];

            // Tarih bilgisini al
            var dateDiv = slide.querySelector('div[style*="background-color"]');
            String dateText = "";
            if (dateDiv != null) {
              var pElement = dateDiv.querySelector('p');
              dateText = pElement?.text.trim() ?? "";
            }

            if (linkUrl.isNotEmpty && addedUrls.contains(linkUrl)) continue;

            if (imageUrl != null && imageUrl.isNotEmpty) {
              imageUrl = imageUrl.trim().replaceAll(" ", "%20");

              if (!imageUrl.startsWith('http')) {
                if (imageUrl.startsWith('/')) {
                  imageUrl = 'https://www.ozal.edu.tr$imageUrl';
                } else {
                  imageUrl = 'https://www.ozal.edu.tr/$imageUrl';
                }
              }

              if (linkUrl.isNotEmpty &&
                  !linkUrl.startsWith('http') &&
                  linkUrl != "#") {
                if (linkUrl.startsWith('/')) {
                  linkUrl = 'https://www.ozal.edu.tr$linkUrl';
                } else {
                  linkUrl = 'https://www.ozal.edu.tr/$linkUrl';
                }
              }

              String optimizedUrl =
                  "https://wsrv.nl/?url=$imageUrl&w=600&q=75&output=webp";

              fetchedEvents.add({
                "image": optimizedUrl,
                "url": linkUrl,
                "date": dateText,
              });

              addedUrls.add(linkUrl);
            }
          }

          if (!mounted) return;
          setState(() {
            eventsList = fetchedEvents;
            isEventsLoading = false;
          });
        } else {
          if (!mounted) return;
          setState(() {
            isEventsLoading = false;
          });
        }
      } else {
        if (!mounted) return;
        setState(() {
          isEventsLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Etkinlik çekme hatası: $e");
      if (!mounted) return;
      setState(() {
        isEventsLoading = false;
      });
    }
  }

  // --- SAYFA YÖNLENDİRMELERİ ---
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
    if (url.isEmpty || url == "#") return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WebsiteViewScreen(title: title, url: url),
      ),
    );
  }

  void _showImageDialog(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: InteractiveViewer(
                  panEnabled: true,
                  minScale: 0.5,
                  maxScale: 4.0,
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.contain,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: CircleAvatar(
                  backgroundColor: Colors.black.withOpacity(0.7),
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // HEADER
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

          // İÇERİK
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 15),
                  _buildNewsSlider(context),

                  const SizedBox(height: 35),

                  // 🔥 YENİ YATAY HIZLI MENÜ 🔥
                  _buildHorizontalMenu(context),

                  const SizedBox(height: 35),

                  // ETKİNLİKLER BÖLÜMÜ
                  _buildEventsSlider(context),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // SLIDER WIDGET
  Widget _buildNewsSlider(BuildContext context) {
    if (isLoading) {
      return const SizedBox(
        height: 220,
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF262f59)),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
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
            height: 220.0,
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
            autoPlayInterval: const Duration(seconds: 5),
          ),
          items: newsList.map((news) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.grey[200],
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: GestureDetector(
                          onTap: () => _openUrlInApp(
                            context,
                            "Haber Detayı",
                            news['url']!,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: CachedNetworkImage(
                              imageUrl: news['image']!,
                              httpHeaders: _siteHeaders,
                              fit: BoxFit.fill,
                              placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                              errorWidget: (context, url, error) =>
                                  const Center(
                                    child: Icon(
                                      Icons.broken_image,
                                      color: Colors.grey,
                                    ),
                                  ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: Material(
                          color: Colors.black.withOpacity(0.6),
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () =>
                                _showImageDialog(context, news['image']!),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Icon(
                                Icons.zoom_in,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  // 🔥 YENİ YATAY MENÜ WIDGET'I 🔥
  Widget _buildHorizontalMenu(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 5),
          child: Text(
            "Hızlı Menü",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF262f59),
            ),
          ),
        ),
        SizedBox(
          height: 110, // Menünün yüksekliği
          child: ListView(
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildCompactMenuItem(
                context,
                label: 'Akademik\nTakvim',
                icon: Icons.calendar_month_outlined,
                color: const Color(0xFF2596be),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AcademicCalendarScreen(),
                  ),
                ),
              ),
              _buildCompactMenuItem(
                context,
                label: 'Yemek\nListesi',
                icon: Icons.restaurant_menu,
                color: const Color(0xFF2596be),
                onTap: () => _openPdfAsset(
                  context,
                  'Yemek Listesi',
                  'assets/pdfs/2026-ocak_ayi_yemek_listesi.pdf',
                ),
              ),
              _buildCompactMenuItem(
                context,
                label: 'Ders\nProgramı',
                icon: Icons.schedule,
                color: const Color(0xFF2596be),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DepartmentSelectionScreen(),
                  ),
                ),
              ),
              _buildCompactMenuItem(
                context,
                label: 'Ring/Ulaşım',
                icon: Icons.directions_bus_filled_outlined,
                color: const Color(0xFF2596be),
                onTap: () {}, // Boş aksiyon
              ),
              _buildCompactMenuItem(
                context,
                label: 'Notlar/OBS',
                icon: Icons.school_outlined,
                color: const Color(0xFF2596be),
                onTap: () => _openUrlInApp(
                  context,
                  'Notlar/OBS',
                  'https://obs.ozal.edu.tr/',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ETKİNLİKLER SLIDER WIDGET
  Widget _buildEventsSlider(BuildContext context) {
    if (isEventsLoading) {
      return const SizedBox(
        height: 247,
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF262f59)),
        ),
      );
    }

    if (eventsList.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
          child: Text(
            "Etkinlikler",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF262f59),
            ),
          ),
        ),
        SizedBox(
          height: 247,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: eventsList.length,
            itemBuilder: (context, index) {
              final event = eventsList[index];
              return Container(
                width: 180,
                margin: const EdgeInsets.only(right: 16),
                child: GestureDetector(
                  onTap: () =>
                      _openUrlInApp(context, "Etkinlik Detayı", event['url']!),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: CachedNetworkImage(
                          imageUrl: event['image']!,
                          httpHeaders: _siteHeaders,
                          width: 180,
                          height: 247,
                          fit: BoxFit.fitHeight,
                          placeholder: (context, url) => Container(
                            width: 180,
                            height: 247,
                            color: Colors.grey[200],
                            child: const Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            width: 180,
                            height: 247,
                            color: Colors.grey[200],
                            child: const Center(
                              child: Icon(
                                Icons.broken_image,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF12A7CD), // rgb(18,167,205)
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                            ),
                          ),
                          child: Text(
                            event['date'] ?? "",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // KÜÇÜK YUVARLAK MENÜ ELEMANI
  Widget _buildCompactMenuItem(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Color color,
    Color iconColor = Colors.black87,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(32),
              child: Container(
                width: 65,
                height: 65,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2), // Hafif saydam arka plan
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: color.withOpacity(0.5), width: 1.5),
                ),
                child: Icon(icon, color: iconColor, size: 30),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 32,
            child: Center(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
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
