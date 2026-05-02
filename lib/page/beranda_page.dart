import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data'; 

Map<String, dynamic>? globalProfileData;

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  void _hapusProfil() {
    if (globalProfileData == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile masih kosong!")),
      );
      return;
    }
    setState(() {
      globalProfileData = null; 
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Data profil berhasil dihapus!"),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  void _tampilForm() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const FormProfileScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: animation.drive(Tween(begin: const Offset(0, 1), end: Offset.zero).chain(CurveTween(curve: Curves.easeOutCubic))),
            child: child,
          );
        },
      ),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildActionButton(
              onPressed: _tampilForm,
              icon: Icons.person_add,
              label: "Tambah Profile",
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 20),
            _buildActionButton(
              onPressed: _hapusProfil,
              icon: Icons.delete_forever,
              label: "Hapus Profile",
              color: Colors.redAccent,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({required VoidCallback onPressed, required IconData icon, required String label, required Color color}) {
    return SizedBox(
      width: 240,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 24),
        label: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          elevation: 4,
        ),
      ),
    );
  }
}

class FormProfileScreen extends StatefulWidget {
  const FormProfileScreen({super.key});

  @override
  State<FormProfileScreen> createState() => _FormProfileScreenState();
}

class _FormProfileScreenState extends State<FormProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  
  Uint8List? _imageBytes;

  final _namaCtrl = TextEditingController(text: globalProfileData?['nama']);
  final _lokasiCtrl = TextEditingController(text: globalProfileData?['lokasi']);
  final _jabatanCtrl = TextEditingController(text: globalProfileData?['jabatan']);
  final _profesiCtrl = TextEditingController(text: globalProfileData?['profesi']);
  final _emailCtrl = TextEditingController(text: globalProfileData?['email']);
  final _hpCtrl = TextEditingController(text: globalProfileData?['hp']);
  final _tentangCtrl = TextEditingController(text: globalProfileData?['tentang']);

  @override
  void initState() {
    super.initState();
    if (globalProfileData?['foto'] != null) {
      _imageBytes = globalProfileData!['foto'];
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    
    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _imageBytes = bytes;
      });
    }
  }

  void _simpanData() {
    if (_formKey.currentState!.validate()) {
      globalProfileData = {
        'nama': _namaCtrl.text,
        'lokasi': _lokasiCtrl.text,
        'jabatan': _jabatanCtrl.text,
        'profesi': _profesiCtrl.text,
        'email': _emailCtrl.text,
        'hp': _hpCtrl.text,
        'tentang': _tentangCtrl.text,
        'foto': _imageBytes,
      };
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Data profil berhasil disimpan! Cek tab Profile."),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(title: const Text("Input Profil"), backgroundColor: Colors.blueAccent, centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey.shade300,
                  backgroundImage: _imageBytes != null ? MemoryImage(_imageBytes!) : null,
                  child: _imageBytes == null
                      ? const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_a_photo, size: 30, color: Colors.grey),
                            Text("Galeri", style: TextStyle(color: Colors.grey, fontSize: 12))
                          ],
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 30),
              
              _buildField(_namaCtrl, "Nama Lengkap", Icons.badge),
              _buildField(_profesiCtrl, "Profesi", Icons.psychology),
              _buildField(_lokasiCtrl, "Lokasi", Icons.location_on),
              _buildField(_jabatanCtrl, "Jabatan", Icons.work),
              _buildField(_emailCtrl, "Email", Icons.email, keyboardType: TextInputType.emailAddress),
              _buildField(_hpCtrl, "No. HP", Icons.phone, keyboardType: TextInputType.phone),
              _buildField(_tentangCtrl, "Tentang Saya", Icons.info_outline, maxLines: 4),
              
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _simpanData,
                icon: const Icon(Icons.check_circle),
                label: const Text("Simpan Data", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController ctrl, String label, IconData icon, {int maxLines = 1, TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueAccent),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        ),
        validator: (v) => v!.isEmpty ? "Tidak boleh kosong" : null,
      ),
    );
  }
}