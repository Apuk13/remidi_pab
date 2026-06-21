import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

//Diya Putri Kinanti 1462300202
class Detail extends StatefulWidget {
  final dynamic artikel;

  const Detail({super.key, required this.artikel});

  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  bool favorite = false;

  @override
  void initState() {
    super.initState();
    cekFavorite();
  }

  void cekFavorite() async {
    final artikel = widget.artikel;
    final idArtikel = artikel['id'].toString();

    final dataFavorite = await FirebaseFirestore.instance
        .collection('favorites')
        .doc(idArtikel)
        .get();

    setState(() {
      favorite = dataFavorite.exists;
    });
  }

  void simpanFavorite() async {
    final artikel = widget.artikel;
    final idArtikel = artikel['id'].toString();

    try {
      if (favorite == false) {
        await FirebaseFirestore.instance
            .collection('favorites')
            .doc(idArtikel)
            .set({
              'id': idArtikel,
              'title': artikel['title'] ?? 'Tidak ada judul',
              'news_site': artikel['news_site'] ?? 'Media tidak tersedia',
              'image_url': artikel['image_url'] ?? '',
              'summary': artikel['summary'] ?? '',
            });

        setState(() {
          favorite = true;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Artikel berhasil ditambahkan ke favorite")),
        );
      } else {
        await FirebaseFirestore.instance
            .collection('favorites')
            .doc(idArtikel)
            .delete();

        setState(() {
          favorite = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Artikel dihapus dari favorite")),
        );
      }
    } catch (e) {
      print(e);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Gagal $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final artikel = widget.artikel;

    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Berita"),
        backgroundColor: Color(0xff10162F),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: simpanFavorite,
            icon: Icon(
              favorite ? Icons.favorite : Icons.favorite_border,
              color: favorite ? Colors.red : Colors.white,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              artikel['image_url'] ?? '',
              width: double.infinity,
              height: 240,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 240,
                  color: Colors.grey[300],
                  child: Icon(Icons.image_not_supported, size: 70),
                );
              },
            ),

            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    artikel['title'] ?? 'Tidak ada judul',
                    style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                  ),

                  Container(height: 10),

                  Text(
                    artikel['news_site'] ?? 'Media tidak tersedia',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  Container(height: 20),

                  Text(
                    artikel['summary'] ?? 'Summary tidak tersedia',
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
