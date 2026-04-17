import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Definisi warna sesuai gambar
    const bgColor = Color(0xFFF8F3EB);
    const primaryGold = Color(0xFFF9E090);
    const textColor = Color(0xFF5D4037); // Warna cokelat teks

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          children: [
            // Foto Profil
            const CircleAvatar(
              radius: 60.0,
              backgroundImage: AssetImage('images/fotoprofil.jpg'),
            ),
            const SizedBox(height: 15),
            // Nama
            const Text(
              "Muhammad Nizar",
              style: TextStyle(
                fontSize: 22,
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),

            // Bagian About
            _buildSectionCard(
              title: "About",
              content: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              color: primaryGold,
            ),

            // Bagian History
            _buildSectionCard(
              title: "History",
              content: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.\n\nLorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              color: Colors.white,
            ),

            // Bagian Skill
            _buildSkillCard(
              title: "Skill",
              skills: ["HTML", "CSS", "Javascript"],
              headerColor: primaryGold,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget Helper untuk Kotak About & History
  Widget _buildSectionCard({required String title, required String content, required Color color}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5D4037))),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 14, color: Color(0xFF5D4037), height: 1.4)),
        ],
      ),
    );
  }

  // Widget Helper untuk Kotak Skill (Kombinasi header kuning & body putih)
  Widget _buildSkillCard({required String title, required List<String> skills, required Color headerColor}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: headerColor,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            ),
            child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5D4037))),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: skills.map((skill) => Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Text(skill, style: const TextStyle(fontSize: 16, color: Color(0xFF5D4037))),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
}