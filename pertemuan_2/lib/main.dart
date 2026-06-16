import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Page',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String nama = "Galang";
  String tentang = "Mahasiswa Informatika";
  String pendidikan = "Teknik Informatika - Semester 4";
  String lokasi = "Bandung";
  String kontak = "galang@gmail.com";

  List<String> skills = ["Flutter", "Dart", "UI/UX", "Figma", "Java"];

  File? profileImage;

  String pengalamanJudul = "Belum Ada";
  String pengalamanDeskripsi = "Tambahkan pengalaman";
  File? pengalamanImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Saya"),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.deepPurple,
              ),
              child: Text(
                "Menu Utama",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profil"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.widgets),
              title: const Text("Widget Gallery"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Widget Gallery"),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.work),
              title: const Text("Upload Pengalaman"),
              onTap: () async {
                Navigator.pop(context);

                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EditPengalamanPage(
                      judul: pengalamanJudul,
                      deskripsi: pengalamanDeskripsi,
                      image: pengalamanImage,
                    ),
                  ),
                );

                if (result != null) {
                  setState(() {
                    pengalamanJudul = result["judul"];
                    pengalamanDeskripsi = result["deskripsi"];
                    pengalamanImage = result["image"];
                  });
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Pengaturan"),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Pengaturan"),
                    content: const Text("Fitur belum tersedia"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 55,
              backgroundImage:
              profileImage != null ? FileImage(profileImage!) : null,
              child: profileImage == null
                  ? const Icon(
                Icons.person,
                size: 60,
              )
                  : null,
            ),
            const SizedBox(height: 10),
            Text(
              nama,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text("Mahasiswa Teknik Informatika"),
            const SizedBox(height: 20),
            const Row(
              children: [
                Expanded(
                  child: StatBox(
                    label: "Post",
                    value: "12",
                  ),
                ),
                Expanded(
                  child: StatBox(
                    label: "Teman",
                    value: "128",
                  ),
                ),
                Expanded(
                  child: StatBox(
                    label: "Like",
                    value: "1.2K",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SectionCard(
              icon: Icons.info,
              title: "Tentang",
              content: tentang,
            ),
            SectionCard(
              icon: Icons.school,
              title: "Pendidikan",
              content: pendidikan,
            ),
            SectionCard(
              icon: Icons.location_on,
              title: "Lokasi",
              content: lokasi,
            ),
            SectionCard(
              icon: Icons.email,
              title: "Kontak",
              content: kontak,
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.star),
                        SizedBox(width: 10),
                        Text(
                          "Skills",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: skills
                          .map(
                            (e) => Chip(
                          label: Text(e),
                        ),
                      )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Pengalaman",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ListTile(
                      leading: pengalamanImage != null
                          ? Image.file(
                        pengalamanImage!,
                        width: 50,
                        fit: BoxFit.cover,
                      )
                          : const Icon(Icons.work),
                      title: Text(pengalamanJudul),
                      subtitle: Text(pengalamanDeskripsi),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.edit),
        label: const Text("Edit Profil"),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EditProfilePage(
                nama: nama,
                tentang: tentang,
                pendidikan: pendidikan,
                lokasi: lokasi,
                kontak: kontak,
                image: profileImage,
              ),
            ),
          );

          if (result != null) {
            setState(() {
              nama = result["nama"];
              tentang = result["tentang"];
              pendidikan = result["pendidikan"];
              lokasi = result["lokasi"];
              kontak = result["kontak"];
              profileImage = result["image"];
            });
          }
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 1,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: "Profil",
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: "Setting",
          ),
        ],
      ),
    );
  }
}

class EditProfilePage extends StatefulWidget {
  final String nama;
  final String tentang;
  final String pendidikan;
  final String lokasi;
  final String kontak;
  final File? image;

  const EditProfilePage({
    super.key,
    required this.nama,
    required this.tentang,
    required this.pendidikan,
    required this.lokasi,
    required this.kontak,
    required this.image,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController namaC;
  late TextEditingController tentangC;
  late TextEditingController pendidikanC;
  late TextEditingController lokasiC;
  late TextEditingController kontakC;

  File? image;

  @override
  void initState() {
    super.initState();
    namaC = TextEditingController(text: widget.nama);
    tentangC = TextEditingController(text: widget.tentang);
    pendidikanC = TextEditingController(text: widget.pendidikan);
    lokasiC = TextEditingController(text: widget.lokasi);
    kontakC = TextEditingController(text: widget.kontak);
    image = widget.image;
  }

  // Tambahan penting: Selalu dispose controller untuk menghindari memory leak!
  @override
  void dispose() {
    namaC.dispose();
    tentangC.dispose();
    pendidikanC.dispose();
    lokasiC.dispose();
    kontakC.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();

    try {
      final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        setState(() {
          image = File(pickedFile.path);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profil")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickImage,
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.deepPurple.shade100,
                    backgroundImage: image != null ? FileImage(image!) : null,
                    child: image == null
                        ? const Icon(
                      Icons.person,
                      size: 60,
                    )
                        : null,
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.deepPurple,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            TextButton.icon(
              onPressed: pickImage,
              icon: const Icon(Icons.photo),
              label: const Text("Ganti Foto dari Galeri"),
            ),
            TextField(
              controller: namaC,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: tentangC,
              decoration: const InputDecoration(labelText: "Tentang"),
            ),
            TextField(
              controller: pendidikanC,
              decoration: const InputDecoration(labelText: "Pendidikan"),
            ),
            TextField(
              controller: lokasiC,
              decoration: const InputDecoration(labelText: "Lokasi"),
            ),
            TextField(
              controller: kontakC,
              decoration: const InputDecoration(labelText: "Kontak"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {
                  "nama": namaC.text,
                  "tentang": tentangC.text,
                  "pendidikan": pendidikanC.text,
                  "lokasi": lokasiC.text,
                  "kontak": kontakC.text,
                  "image": image,
                });
              },
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}

class EditPengalamanPage extends StatefulWidget {
  final String judul;
  final String deskripsi;
  final File? image;

  const EditPengalamanPage({
    super.key,
    required this.judul,
    required this.deskripsi,
    required this.image,
  });

  @override
  State<EditPengalamanPage> createState() => _EditPengalamanPageState();
}

class _EditPengalamanPageState extends State<EditPengalamanPage> {
  late TextEditingController judulC;
  late TextEditingController deskripsiC;

  File? image;

  @override
  void initState() {
    super.initState();
    judulC = TextEditingController(text: widget.judul);
    deskripsiC = TextEditingController(text: widget.deskripsi);
    image = widget.image;
  }

  // Tambahan penting: Dispose controller!
  @override
  void dispose() {
    judulC.dispose();
    deskripsiC.dispose();
    super.dispose();
  }

  Future pickImage() async {
    final picker = ImagePicker();

    final XFile? file = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (file != null) {
      setState(() {
        image = File(file.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Pengalaman")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.deepPurple,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: image != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    image!,
                    fit: BoxFit.cover,
                  ),
                )
                    : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_photo_alternate,
                      size: 60,
                    ),
                    SizedBox(height: 10),
                    Text("Ketuk untuk pilih gambar"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Informasi Pengalaman",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: judulC,
              decoration: const InputDecoration(
                labelText: "Judul",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: deskripsiC,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Deskripsi",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text("Simpan Pengalaman"),
                onPressed: () {
                  Navigator.pop(context, {
                    "judul": judulC.text,
                    "deskripsi": deskripsiC.text,
                    "image": image,
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatBox extends StatelessWidget {
  final String label;
  final String value;

  const StatBox({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        Text(label),
      ],
    );
  }
}

// BUGFIX UTAMA: SectionCard sekarang memanggil parameter yang benar (icon, title, content)
class SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;

  const SectionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Colors.deepPurple,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(content),
      ),
    );
  }
}