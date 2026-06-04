import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Catatan {
  final String id;
  final String judul;
  final String isi;
  final String kategori;
  final DateTime dibuatPada;

  Catatan({
    required this.id,
    required this.judul,
    required this.isi,
    required this.kategori,
    required this.dibuatPada,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas 1: Edit Catatan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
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
  final List<Catatan> _catatan = [
    Catatan(
      id: '1',
      judul: 'Belajar Flutter',
      isi: 'Mempelajari Stateful Widget.',
      kategori: 'Kuliah',
      dibuatPada: DateTime.now(),
    ),
  ];

  void _tambahAtauEditCatatan({Catatan? catatanLama, int? index}) async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormCatatanPage(catatan: catatanLama),
      ),
    );

    if (hasil is Catatan) {
      setState(() {
        if (index != null) {
          _catatan[index] = hasil;
        } else {
          _catatan.add(hasil);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catatan (Fitur Edit)')),
      body: ListView.builder(
        itemCount: _catatan.length,
        itemBuilder: (context, i) {
          final c = _catatan[i];
          return ListTile(
            title: Text(c.judul),
            subtitle: Text(c.kategori),
            onTap: () async {
              // Navigasi ke Detail
              final aksi = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailCatatanPage(catatan: c),
                ),
              );
              
              if (aksi == 'edit') {
                _tambahAtauEditCatatan(catatanLama: c, index: i);
              }
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _tambahAtauEditCatatan(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class FormCatatanPage extends StatefulWidget {
  final Catatan? catatan;
  const FormCatatanPage({super.key, this.catatan});

  @override
  State<FormCatatanPage> createState() => _FormCatatanPageState();
}

class _FormCatatanPageState extends State<FormCatatanPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _judulCtrl;
  late TextEditingController _isiCtrl;
  late String _kategori;

  @override
  void initState() {
    super.initState();
    _judulCtrl = TextEditingController(text: widget.catatan?.judul ?? '');
    _isiCtrl = TextEditingController(text: widget.catatan?.isi ?? '');
    _kategori = widget.catatan?.kategori ?? 'Kuliah';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.catatan == null ? 'Tambah' : 'Edit')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _judulCtrl,
              decoration: const InputDecoration(labelText: 'Judul'),
              validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
            ),
            DropdownButtonFormField<String>(
              value: _kategori,
              items: ['Kuliah', 'Tugas', 'Pribadi', 'Lainnya']
                  .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                  .toList(),
              onChanged: (v) => setState(() => _kategori = v!),
            ),
            TextFormField(
              controller: _isiCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Isi'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.pop(
                    context,
                    Catatan(
                      id: widget.catatan?.id ?? DateTime.now().toString(),
                      judul: _judulCtrl.text,
                      isi: _isiCtrl.text,
                      kategori: _kategori,
                      dibuatPada: widget.catatan?.dibuatPada ?? DateTime.now(),
                    ),
                  );
                }
              },
              child: const Text('Simpan'),
            )
          ],
        ),
      ),
    );
  }
}

class DetailCatatanPage extends StatelessWidget {
  final Catatan catatan;
  const DetailCatatanPage({super.key, required this.catatan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Navigator.pop(context, 'edit'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(catatan.judul, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(catatan.kategori, style: const TextStyle(color: Colors.grey)),
            const Divider(),
            Text(catatan.isi),
          ],
        ),
      ),
    );
  }
}
