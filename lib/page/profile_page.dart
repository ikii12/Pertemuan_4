import 'package:flutter/material.dart';
import 'package:pertemuan4/page/beranda_page.dart';
import 'dart:typed_data'; 

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _showDetails = false;

  @override
  Widget build(BuildContext context) {
    if (globalProfileData == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("My Profile"), backgroundColor: Colors.blueAccent, centerTitle: true),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.person_off, size: 80, color: Colors.grey),
              SizedBox(height: 16),
              Text("Profil belum ditambahkan.\nSilakan isi dari menu Beranda.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        title: const Text("My Profile"),
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: const BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    backgroundImage: globalProfileData!['foto'] != null
                        ? MemoryImage(globalProfileData!['foto'] as Uint8List)
                        : null,
                    child: globalProfileData!['foto'] == null
                        ? const Icon(Icons.person, size: 60, color: Colors.blueAccent)
                        : null,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    globalProfileData!['nama'] ?? '-',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(
                    globalProfileData!['profesi'] ?? '-',
                    style: const TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _showDetails = !_showDetails;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: Text(_showDetails ? "Sembunyikan Detail" : "Lihat Detail Profil"),
                  ),
                ],
              ),
            ),

            if (_showDetails)
              Padding(
                padding: const EdgeInsets.all(20),
                child: TweenAnimationBuilder(
                  duration: const Duration(milliseconds: 400),
                  tween: Tween<double>(begin: 0, end: 1),
                  builder: (context, double val, child) {
                    return Opacity(
                      opacity: val,
                      child: Column(
                        children: [
                          _buildDetailCard(Icons.work, "Jabatan", globalProfileData!['jabatan'] ?? '-'),
                          _buildDetailCard(Icons.location_on, "Lokasi", globalProfileData!['lokasi'] ?? '-'),
                          _buildDetailCard(Icons.email, "Email", globalProfileData!['email'] ?? '-'),
                          _buildDetailCard(Icons.phone, "No. HP", globalProfileData!['hp'] ?? '-'),
                          _buildDetailCard(Icons.info_outline, "Tentang Saya", globalProfileData!['tentang'] ?? '-'),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(IconData icon, String label, String value) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueAccent),
        title: Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        subtitle: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
      ),
    );
  }
}