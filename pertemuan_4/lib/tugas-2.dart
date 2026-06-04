import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Catatan {
  final String judul;
  final String kategori;

  Catatan({required this.judul, required this.kategori});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.amber),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Catatan> _semuaCatatan = [
    Catatan(judul: 'Tugas Mobile', kategori: 'Tugas'),
    Catatan(judul: 'Belajar Dart', kategori: 'Kuliah'),
    Catatan(judul: 'Beli Susu', kategori: 'Pribadi'),
    Catatan(judul: 'Rapat Organisasi', kategori: 'Lainnya'),
  ];

  String _filterKategori = 'Semua';
  final _kategoriOpsi = ['Semua', 'Kuliah', 'Tugas', 'Pribadi', 'Lainnya'];

  @override
  Widget build(BuildContext context) {
    // Logika Filter
    final listTampil = _filterKategori == 'Semua'
        ? _semuaCatatan
        : _semuaCatatan.where((c) => c.kategori == _filterKategori).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Filter Kategori'),
        actions: [
          DropdownButton<String>(
            value: _filterKategori,
            underline: const SizedBox(),
            icon: const Icon(Icons.filter_list, color: Colors.black),
            items: _kategoriOpsi.map((k) {
              return DropdownMenuItem(value: k, child: Text(k));
            }).toList(),
            onChanged: (v) {
              setState(() => _filterKategori = v!);
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: ListView.builder(
        itemCount: listTampil.length,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text(listTampil[i].judul),
            subtitle: Text(listTampil[i].kategori),
          );
        },
      ),
    );
  }
}
