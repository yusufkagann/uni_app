import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CampusScreen extends StatelessWidget {
  const CampusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // FAKÜLTE VERİLERİ
    final List<Map<String, dynamic>> faculties = [
      {
        'name': 'Tıp Fakültesi',
        'image': 'assets/images/mtu-tip.jpg',
        'location': const LatLng(38.463600156590296, 38.355215567314765),
        'phoneNumber': '0422 846 12 55',
        'websiteUrl': 'https://tipfakultesi.ozal.edu.tr/',
        'departments': ['Tıp'],
      },
      {
        'name': 'Sağlık Bilimleri Fakültesi',
        'image': 'assets/images/mtu-saglik-bilimleri.jpg',
        'location': const LatLng(38.463600156590296, 38.355215567314765),
        'phoneNumber': '0422 504 80 00',
        'websiteUrl': 'https://saglikbilimleri.ozal.edu.tr/',
        'departments': [
          'Acil Yardım ve Afet Yönetimi',
          'Beslenme ve Diyetetik',
          'Ebelik',
          'Egzersiz ve Spor Bilimleri',
          'Gerontoloji',
          'Hemşirelik',
          'Sosyal Hizmet',
        ],
      },
      {
        'name': 'Mühendislik ve Doğa Bilimleri',
        'image': 'assets/images/mtu-sbbf-muhendislik.png',
        'location': const LatLng(38.32513706842321, 38.205431464426375),
        'phoneNumber': '0422 846 12 55',
        'websiteUrl': 'https://mdbf.ozal.edu.tr/',
        'departments': [
          'Bilgisayar Mühendisliği',
          'Biyomühendislik',
          'Elektrik Elektronik Mühendisliği',
          'Mühendislik Temel Bilimleri',
          'İnşaat Mühendisliği',
          'Yazılım Mühendisliği',
        ],
      },
      {
        'name': 'Sanat, Tasarım ve Mimarlık',
        'image': 'assets/images/mtu-sanat-tasarim-mimarlik.jpg',
        'location': const LatLng(38.331302341609145, 38.203888614425345),
        'phoneNumber': '0422 846 12 55',
        'websiteUrl': 'https://mimarlik.ozal.edu.tr',
        'departments': [
          'Görsel İletişim Tasarım',
          'Sahne Sanatları Bölümü',
          'Müzik Bölümü',
          'Resim Bölümü',
          'Radyo, Televizyon ve Sinema Bölümü',
          'İç Mimarlık Bölümü',
          'Endüstriyel Tasarım Bölümü',
        ],
      },
      {
        'name': 'Ziraat Fakültesi',
        'image': 'assets/images/mtu-ziraat.jpg',
        'location': const LatLng(38.462959583591044, 38.35678304189355),
        'phoneNumber': '0422 846 12 55',
        'websiteUrl': 'https://ziraat.ozal.edu.tr',
        'departments': [
          'Bahçe Bitkileri',
          'Bitki Koruma',
          'Biyosistem Mühendisliği',
          'Su Ürünleri Mühendisliği Bölümü',
          'Tarım Ekonomisi Bölümü',
          'Tarla Bitkileri Bölümü',
          'Toprak Bilimi ve Bitki Besleme Bölümü',
          'Zootekni Bölümü',
        ],
      },
      {
        'name': 'Sosyal ve Beşeri Bilimler',
        'image': 'assets/images/mtu-sbbf-muhendislik.png',
        'location': const LatLng(38.32487609454158, 38.20522908367129),
        'phoneNumber': '0422 846 12 55',
        'websiteUrl': 'https://sbbf.ozal.edu.tr/',
        'departments': [
          'İngilizce Mütercim ve Tercümanlık Bölümü',
          'Kültür Varlıklarını Koruma ve Onarım Bölümü',
          'Muhasebe ve Finans Yönetimi Bölümü',
          'Psikoloji Bölümü',
          'Siyaset Bilimi ve Kamu Yönetimi Bölümü',
          'Sosyoloji Bölümü',
          'Tarih Bölümü',
          'Turizm İşletmeciliği Bölümü',
          'Türk Dili ve Edebiyatı Bölümü',
          'Uluslararası İşletme Yönetimi Bölümü',
          'Uluslararası Ticaret ve Finansman Bölümü',
          'Yeni Medya ve İletişim Bölümü',
          'Yönetim Bilişim Sistemleri Bölümü',
        ],
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Fakülteler',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF262f59), Color(0xFF2596be)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: faculties.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final faculty = faculties[index];
          return _buildCampusCard(context, faculty);
        },
      ),
    );
  }

  // KART TASARIMI
  Widget _buildCampusCard(BuildContext context, Map<String, dynamic> faculty) {
    // Hem Asset hem Network image kontrolü
    ImageProvider imageProvider;
    if (faculty['image'].toString().startsWith('http')) {
      imageProvider = NetworkImage(faculty['image']);
    } else {
      imageProvider = AssetImage(faculty['image']);
    }

    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
        image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // DETAY SAYFASINA GİT
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FacultyDetailScreen(
                  facultyName: faculty['name'],
                  departments: faculty['departments'],
                  location: faculty['location'],
                  // imageUrl artık detay sayfasında kullanılmıyor ama
                  // constructor yapısını bozmamak için gönderebiliriz veya silebiliriz.
                  // Kolaylık olsun diye gönderiyorum ama kullanmıyorum.
                  imageUrl: faculty['image'],
                  phoneNumber: faculty['phoneNumber'],
                  websiteUrl: faculty['websiteUrl'],
                ),
              ),
            );
          },
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF262f59).withOpacity(0.9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          faculty['name'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const CircleAvatar(
                      backgroundColor: Colors.white24,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ],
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
// CANLI GOOGLE HARİTALI DETAY EKRANI
// ---------------------------------------------------------
class FacultyDetailScreen extends StatefulWidget {
  final String facultyName;
  final List<String> departments;
  final LatLng location;
  final String
  imageUrl; // Artık kullanılmıyor ama constructor'da bıraktım hata vermesin diye
  final String? phoneNumber;
  final String? websiteUrl;

  const FacultyDetailScreen({
    super.key,
    required this.facultyName,
    required this.departments,
    required this.location,
    required this.imageUrl,
    this.phoneNumber,
    this.websiteUrl,
  });

  @override
  State<FacultyDetailScreen> createState() => _FacultyDetailScreenState();
}

class _FacultyDetailScreenState extends State<FacultyDetailScreen> {
  late GoogleMapController mapController;

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  Future<void> _makeCall() async {
    if (widget.phoneNumber != null) {
      final Uri uri = Uri.parse('tel:${widget.phoneNumber}');
      if (!await launchUrl(uri)) {}
    }
  }

  Future<void> _openWeb() async {
    if (widget.websiteUrl != null) {
      final Uri uri = Uri.parse(widget.websiteUrl!);
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {}
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.facultyName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF262f59), Color(0xFF2596be)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. CANLI HARİTA
            SizedBox(
              height: 300,
              child: GoogleMap(
                onMapCreated: _onMapCreated,
                mapType: MapType.terrain,
                initialCameraPosition: CameraPosition(
                  target: widget.location,
                  zoom: 15.0,
                ),
                markers: {
                  Marker(
                    markerId: MarkerId(widget.facultyName),
                    position: widget.location,
                    infoWindow: InfoWindow(title: widget.facultyName),
                  ),
                },
                gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                  Factory<OneSequenceGestureRecognizer>(
                    () => EagerGestureRecognizer(),
                  ),
                },
                zoomControlsEnabled: true,
              ),
            ),

            // --- BURADAKİ RESİM ŞERİDİ KALDIRILDI ---
            // Artık haritanın altında direkt bilgiler başlıyor

            // 2. BİLGİLER
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text(
                    widget.facultyName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF262f59),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      if (widget.phoneNumber != null)
                        InkWell(
                          onTap: _makeCall,
                          child: Column(
                            children: [
                              const CircleAvatar(
                                radius: 24,
                                backgroundColor: Color(0xFF262f59),
                                child: Icon(Icons.phone, color: Colors.white),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                widget.phoneNumber!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (widget.websiteUrl != null)
                        InkWell(
                          onTap: _openWeb,
                          child: Column(
                            children: [
                              const CircleAvatar(
                                radius: 24,
                                backgroundColor: Colors.redAccent,
                                child: Icon(
                                  Icons.language,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "Web Sitesi",
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            const Divider(thickness: 1, height: 1),

            // 3. BÖLÜMLER
            Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              color: Colors.grey[50],
              child: const Text(
                "Bölümler",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.departments.length,
              itemBuilder: (context, index) {
                return Container(
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: Colors.black12)),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 5,
                    ),
                    leading: const Icon(Icons.school, color: Color(0xFF2596be)),
                    title: Text(
                      widget.departments[index],
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Colors.grey,
                      size: 20,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
