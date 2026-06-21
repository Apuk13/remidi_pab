import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:remidi_pab/HalamanDaftar.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

//Diya Putri Kinanti 1462300202
class _ProfileState extends State<Profile> {
  String nama = '';
  String email = '';
  String instagram = '-';
  String foto = 'https://cdn-icons-png.flaticon.com/512/149/149071.png';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfileFromFirestore();
  }

  void loadProfileFromFirestore() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? uid = prefs.getString('uid');

      if (uid == null) {
        setState(() => isLoading = false);
        return;
      }

      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();

      if (doc.exists) {
        final data = doc.data()!;
        setState(() {
          nama = data['nama'] ?? '-';
          email = data['email'] ?? '-';
          instagram = data['instagram'] ?? '-';
          foto =
              data['foto'] ??
              'https://cdn-icons-png.flaticon.com/512/149/149071.png';
          isLoading = false;
        });
      } else {
        setState(() {
          nama = prefs.getString('nama') ?? '-';
          email = prefs.getString('email') ?? '-';
          instagram = prefs.getString('instagram') ?? '-';
          isLoading = false;
        });
      }
    } catch (e) {
      print("Gagal load profil: $e");
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      setState(() {
        nama = prefs.getString('nama') ?? '-';
        email = prefs.getString('email') ?? '-';
        instagram = prefs.getString('instagram') ?? '-';
        isLoading = false;
      });
    }
  }

  void prosesLogout() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Konfirmasi Logout"),
        content: Text("Apakah Anda yakin ingin keluar?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Batal"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              try {
                final SharedPreferences prefs =
                    await SharedPreferences.getInstance();
                await prefs.clear();

                await FirebaseAuth.instance.signOut();

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const Daftar()),
                  (route) => false,
                );
              } catch (e) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Logout gagal: $e")));
              }
            },
            child: Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void editInstagram() {
    final controller = TextEditingController(text: instagram);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Edit Instagram"),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: "@username",
            prefixIcon: Icon(Icons.camera_alt),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Batal"),
          ),
          TextButton(
            onPressed: () async {
              try {
                final SharedPreferences prefs =
                    await SharedPreferences.getInstance();
                final String? uid = prefs.getString('uid');

                if (uid != null) {
                  await FirebaseFirestore.instance
                      .collection('users')
                      .doc(uid)
                      .update({'instagram': controller.text});
                }

                await prefs.setString('instagram', controller.text);

                setState(() {
                  instagram = controller.text;
                });

                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Instagram berhasil diperbarui")),
                );
              } catch (e) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Gagal update: $e")));
              }
            },
            child: Text("Simpan"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F6FA),
      appBar: AppBar(
        title: Text("Profile"),
        backgroundColor: Color(0xff10162F),
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    color: Color(0xff10162F),
                    padding: EdgeInsets.only(
                      top: 30,
                      bottom: 40,
                      left: 20,
                      right: 20,
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.white24,
                          backgroundImage: NetworkImage(foto),
                          onBackgroundImageError: (_, __) {},
                        ),
                        SizedBox(height: 14),
                        Text(
                          nama,
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          email,
                          style: TextStyle(fontSize: 14, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Informasi Akun",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 12),
                        _infoCard(
                          icon: Icons.person,
                          label: "Nama Lengkap",
                          value: nama,
                        ),
                        SizedBox(height: 10),
                        _infoCard(
                          icon: Icons.email,
                          label: "Email",
                          value: email,
                        ),
                        SizedBox(height: 10),
                        _infoCard(
                          icon: Icons.camera_alt,
                          label: "Instagram",
                          value: instagram,
                          trailing: IconButton(
                            icon: Icon(
                              Icons.edit,
                              color: Colors.blue,
                              size: 20,
                            ),
                            onPressed: editInstagram,
                          ),
                        ),
                        SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: prosesLogout,
                            icon: Icon(Icons.logout, color: Colors.white),
                            label: Text(
                              "Log Out",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String label,
    required String value,
    Widget? trailing,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xff10162F).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Color(0xff10162F), size: 20),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.black45),
                ),
                SizedBox(height: 3),
                Text(
                  value.isEmpty ? '-' : value,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}
