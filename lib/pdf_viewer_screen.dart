import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfViewerScreen extends StatefulWidget {
  final String assetPath; // Hem yerel yol hem URL olabilir
  final String title;

  const PdfViewerScreen({
    super.key,
    required this.assetPath,
    required this.title,
  });

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  bool _isLoading = true;
  String? _errorMessage; // Hata mesajını tutmak için

  @override
  Widget build(BuildContext context) {
    final bool isNetwork = widget.assetPath.startsWith('http');

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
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
      body: Stack(
        children: [
          if (isNetwork)
            SfPdfViewer.network(
              widget.assetPath,
              onDocumentLoaded: (PdfDocumentLoadedDetails details) {
                if (mounted) setState(() => _isLoading = false);
              },
              onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
                if (mounted) {
                  setState(() {
                    _isLoading = false;
                    _errorMessage =
                        "Hata: ${details.error}\nAçıklama: ${details.description}";
                  });
                }
              },
            )
          else
            SfPdfViewer.asset(
              widget.assetPath,
              onDocumentLoaded: (PdfDocumentLoadedDetails details) {
                if (mounted) setState(() => _isLoading = false);
              },
              onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
                if (mounted) {
                  setState(() {
                    _isLoading = false;
                    _errorMessage = "Dosya bulunamadı: ${widget.assetPath}";
                  });
                }
              },
            ),

          // YÜKLENİYOR ANİMASYONU
          if (_isLoading)
            Container(
              color: Colors.white,
              child: const Center(
                child: CircularProgressIndicator(color: Color(0xFF2596be)),
              ),
            ),

          // HATA MESAJI EKRANI (Eğer hata varsa bu gözükür)
          if (_errorMessage != null)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 50,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "PDF Açılamadı!",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey),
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
