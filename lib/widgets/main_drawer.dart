import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    String currentRoute = ModalRoute.of(context)?.settings.name ?? '';

    Widget buildListTile(String title, IconData icon, String route) {
      bool isSelected = currentRoute == route;
      return ListTile(
        leading: Icon(icon, color: isSelected ? Colors.orange : Colors.white70),
        title: Text(title, style: TextStyle(color: isSelected ? Colors.orange : Colors.white70, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
        tileColor: isSelected ? Colors.orange.withOpacity(0.1) : null,
        onTap: () {
          Navigator.pop(context); // Tutup drawer terlebih dahulu
          if (!isSelected) {
            if (route == '/home') {
               // Jika ke home, kita pop all the way back
               Navigator.pushNamedAndRemoveUntil(context, '/home', (r) => false);
            } else {
               Navigator.pushNamed(context, route);
            }
          }
        },
      );
    }

    return Drawer(
      backgroundColor: const Color(0xFF1E1E1E),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF121212)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.motorcycle, size: 50, color: Colors.orangeAccent),
                SizedBox(height: 10),
                Text('Rombongan Curug', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                Text('Menu Aplikasi', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          buildListTile('Peserta Touring', Icons.people, '/home'),
          buildListTile('Jurnal Perjalanan', Icons.article, '/posts'),
          buildListTile('Diskusi Rombongan', Icons.comment, '/comments'),
          buildListTile('Album Dokumentasi', Icons.photo_album, '/albums'),
          buildListTile('Galeri Foto', Icons.photo, '/photos'),
          buildListTile('Checklist Persiapan', Icons.check_box, '/todos'),
          const Divider(color: Colors.grey),
          buildListTile('Profil Koordinator', Icons.person, '/profile'),
        ],
      ),
    );
  }
}
