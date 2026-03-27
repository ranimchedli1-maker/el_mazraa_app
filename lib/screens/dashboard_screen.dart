import 'package:flutter/material.dart';
import 'add_archive_screen.dart';
import 'scan_archive_screen.dart';

class DashboardScreen extends StatelessWidget {
  final String userCin;

  DashboardScreen({required this.userCin});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F7F5),
      appBar: AppBar(
        title: Text("Accueil"),
        backgroundColor: Color(0xFF1B5E20),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            Image.asset('assets/el_mazraa_logo.jpg', height: 70),

            SizedBox(height: 10),

            Text(
              "Mazraa Archive",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B5E20),
              ),
            ),

            SizedBox(height: 30),

            buildCard(context, Icons.add_box, "Ajouter Archive",
                AddArchiveScreen(userCin: userCin)),

            buildCard(context, Icons.qr_code_scanner,
                "Scanner Archive", ScanArchiveScreen()),
          ],
        ),
      ),
    );
  }

  Widget buildCard(
      context, IconData icon, String title, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 20),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black26, blurRadius: 10)
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 35),
            SizedBox(width: 20),
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}