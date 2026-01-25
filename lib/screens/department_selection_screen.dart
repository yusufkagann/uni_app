// lib/screens/department_selection_screen.dart
import 'package:flutter/material.dart';
import '../data/app_data.dart'; // Verileri buradan çekiyoruz!
import '../pdf_viewer_screen.dart';

class DepartmentSelectionScreen extends StatefulWidget {
  const DepartmentSelectionScreen({super.key});

  @override
  State<DepartmentSelectionScreen> createState() =>
      _DepartmentSelectionScreenState();
}

class _DepartmentSelectionScreenState extends State<DepartmentSelectionScreen> {
  List<Map<String, String>> filteredDepartments = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Verileri sırala
    departments.sort((a, b) => a['name']!.compareTo(b['name']!));
    filteredDepartments = departments;
  }

  void _filterDepartments(String query) {
    setState(() {
      filteredDepartments = departments
          .where(
            (dept) => dept['name']!.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  void _openScheduleInApp(String url, String departmentName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerScreen(
          title: '$departmentName Ders Programı',
          assetPath: url,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "Bölümünü Seç",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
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
      body: Column(
        children: [
          // Arama Kutusu
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: TextField(
              controller: searchController,
              onChanged: _filterDepartments,
              decoration: InputDecoration(
                hintText: 'Bölüm Ara...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF262f59)),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // Liste
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredDepartments.length,
              itemBuilder: (context, index) {
                final dept = filteredDepartments[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2596be).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.picture_as_pdf,
                        color: Color(0xFF2596be),
                      ),
                    ),
                    title: Text(
                      dept['name']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: const Icon(Icons.open_in_new, color: Colors.grey),
                    onTap: () =>
                        _openScheduleInApp(dept['url']!, dept['name']!),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
