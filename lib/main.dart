import 'package:flutter/material.dart';

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profil Diri',
      theme: ThemeData(
        colorSchemeSeed: Colors.blueAccent,
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: const Text(
          'Profil Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 3,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Foto Profil
              CircleAvatar(
                radius: 65,
                backgroundImage: AssetImage('assets/images/profil.jpg'),
              ),

              const SizedBox(height: 15),

              // Nama dan Informasi Singkat
              const Text(
                'Ali Sofyan',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 6),
              const Text(
                'Mahasiswa Informatika',
                style: TextStyle(fontSize: 17, color: Colors.black54),
              ),
              const Text(
                'Universitas Muhammadiyah Sidoarjo',
                style: TextStyle(fontSize: 14, color: Colors.black45),
              ),

              const SizedBox(height: 30),

              // 🔘 Tombol Aksi
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          title: const Text(
                            'Hai 👋',
                            textAlign: TextAlign.center,
                          ),
                          content: const Text(
                            'Halo! Terima kasih sudah melihat profil saya 😊',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 16),
                          ),
                          actionsAlignment: MainAxisAlignment.center,
                          actions: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blueAccent,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 10),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Tutup',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: const Icon(Icons.waving_hand_outlined),
                    label: const Text('Sapa'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 4,
                    ),
                  ),
                  const SizedBox(width: 16),
                  OutlinedButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15)),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.contact_page,
                                  color: Colors.blueAccent),
                              SizedBox(width: 8),
                              Text('Kontak Saya',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87)),
                            ],
                          ),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Divider(color: Colors.blueAccent, thickness: 1),
                              SizedBox(height: 10),
                              ListTile(
                                leading: Icon(Icons.phone,
                                    color: Colors.green, size: 26),
                                title: Text('0812-3456-7890',
                                    style: TextStyle(fontSize: 15)),
                              ),
                              ListTile(
                                leading: Icon(Icons.email,
                                    color: Colors.redAccent, size: 26),
                                title: Text('alisofyan@email.com',
                                    style: TextStyle(fontSize: 15)),
                              ),
                              ListTile(
                                leading: Icon(Icons.school,
                                    color: Colors.indigo, size: 26),
                                title: Text('Program Studi: Informatika',
                                    style: TextStyle(fontSize: 15)),
                              ),
                              SizedBox(height: 10),
                            ],
                          ),
                          actionsAlignment: MainAxisAlignment.center,
                          actions: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blueAccent,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 25, vertical: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: const Text(
                                'Tutup',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: const Icon(Icons.contact_mail_outlined),
                    label: const Text('Kontak'),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.blueAccent),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ✨ Keahlian (Rata Tengah)
              const Text(
                'Keahlian',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black87),
              ),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: const [
                  Chip(label: Text('HTML')),
                  Chip(label: Text('CSS')),
                  Chip(label: Text('UI/UX')),
                  Chip(label: Text('Javascript')),
                ],
              ),

              const SizedBox(height: 40),

              const SizedBox(height: 60),

              // ⚫ Footer
              Container(
                width: double.infinity,
                color: Colors.black87,
                padding:
                    const EdgeInsets.symmetric(vertical: 25, horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      '© 2025 Portfolio Ali Sofyan. All Rights Reserved.',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                      textAlign: TextAlign.center,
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
