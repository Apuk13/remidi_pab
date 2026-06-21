import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

//Diya Putri Kinanti 1462300202
class _NotificationPageState extends State<NotificationPage> {
  final List<Map<String, dynamic>> notifications = [
    {
      'icon': Icons.rocket_launch,
      'iconColor': Colors.blue,
      'title': 'Berita Terbaru Tersedia',
      'message': 'Ada 5 artikel baru tentang misi luar angkasa hari ini.',
      'time': '2 menit lalu',
      'isRead': false,
    },
    {
      'icon': Icons.favorite,
      'iconColor': Colors.red,
      'title': 'Artikel Disimpan',
      'message': 'Artikel berhasil ditambahkan ke daftar favorite Anda.',
      'time': '15 menit lalu',
      'isRead': false,
    },
    {
      'icon': Icons.public,
      'iconColor': Colors.green,
      'title': 'SpaceNews Core Update',
      'message': 'NASA mengumumkan misi baru ke Mars yang dijadwalkan 2026.',
      'time': '1 jam lalu',
      'isRead': true,
    },
    {
      'icon': Icons.satellite_alt,
      'iconColor': Colors.orange,
      'title': 'Peluncuran Roket',
      'message': 'SpaceX Falcon 9 berhasil mendarat kembali setelah misi ISS.',
      'time': '3 jam lalu',
      'isRead': true,
    },
    {
      'icon': Icons.star,
      'iconColor': Colors.purple,
      'title': 'Artikel Populer',
      'message':
          'Teleskop James Webb menemukan galaksi tertua yang pernah ada.',
      'time': '5 jam lalu',
      'isRead': true,
    },
    {
      'icon': Icons.notifications_active,
      'iconColor': Colors.teal,
      'title': 'Siaran Langsung',
      'message':
          'Live streaming peluncuran roket Artemis II tersedia sekarang.',
      'time': '8 jam lalu',
      'isRead': true,
    },
    {
      'icon': Icons.science,
      'iconColor': Colors.indigo,
      'title': 'Penemuan Baru',
      'message': 'Para ilmuwan menemukan planet mirip bumi di luar tata surya.',
      'time': '1 hari lalu',
      'isRead': true,
    },
    {
      'icon': Icons.public,
      'iconColor': Colors.blue,
      'title': 'SpaceNews Core',
      'message': 'Selamat datang! Mulai jelajahi berita luar angkasa terkini.',
      'time': '2 hari lalu',
      'isRead': true,
    },
  ];

  void tandaiSemua() {
    setState(() {
      for (var notif in notifications) {
        notif['isRead'] = true;
      }
    });
  }

  int get jumlahBelumDibaca =>
      notifications.where((n) => n['isRead'] == false).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F6FA),
      appBar: AppBar(
        title: Text("Notification"),
        backgroundColor: Color(0xff10162F),
        foregroundColor: Colors.white,
        actions: [
          if (jumlahBelumDibaca > 0)
            TextButton(
              onPressed: tandaiSemua,
              child: Text(
                "Tandai semua",
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          if (jumlahBelumDibaca > 0)
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(14),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.circle_notifications,
                    color: Colors.blue,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "$jumlahBelumDibaca notifikasi belum dibaca",
                    style: TextStyle(
                      color: Colors.blue.shade800,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notif = notifications[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      notifications[index]['isRead'] = true;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: notif['isRead'] == false
                          ? Colors.blue.shade50
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: (notif['iconColor'] as Color).withValues(
                                alpha: 0.12,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              notif['icon'] as IconData,
                              color: notif['iconColor'] as Color,
                              size: 24,
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        notif['title'],
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                    if (notif['isRead'] == false)
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: Colors.blue,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                  ],
                                ),
                                SizedBox(height: 4),
                                Text(
                                  notif['message'],
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.black54,
                                    height: 1.4,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  notif['time'],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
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
