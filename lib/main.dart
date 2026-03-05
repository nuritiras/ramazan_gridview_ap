import 'package:flutter/material.dart';

void main() => runApp(RamazanUygulamasi());

class RamazanUygulamasi extends StatelessWidget {
  const RamazanUygulamasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: RamazanAnaSayfa(),
    );
  }
}

class RamazanAnaSayfa extends StatelessWidget {
  // Grid'de gösterilecek veriler
  final List<Map<String, dynamic>> kategoriler = [
    {"baslik": "İmsakiye", "ikon": Icons.access_time, "renk": Colors.green[800]},
    {"baslik": "Dualar", "ikon": Icons.menu_book, "renk": Colors.amber[700]},
    {"baslik": "Hadisler", "ikon": Icons.auto_stories, "renk": Colors.green[700]},
    {"baslik": "Zikirmatik", "ikon": Icons.fingerprint, "renk": Colors.amber[800]},
    {"baslik": "İftar Menüsü", "ikon": Icons.restaurant, "renk": Colors.green[600]},
    {"baslik": "Yakındaki Camiler", "ikon": Icons.mosque, "renk": Colors.amber[900]},
  ];

  RamazanAnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hayırlı Ramazanlar"),
        backgroundColor: Color(0xFF1B5E20), // Koyu Yeşil
        centerTitle: true,
      ),
      body: Container(
        color: Color(0xFFF5F5DC), // Krem rengi arka plan
        padding: EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Yan yana 2 kart
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.1, // Kartların genişlik/yükseklik oranı
          ),
          itemCount: kategoriler.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: InkWell(
                // ignore: avoid_print
                onTap: () => print("${kategoriler[index]['baslik']} tıklandı"),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      kategoriler[index]['ikon'],
                      size: 50,
                      color: kategoriler[index]['renk'],
                    ),
                    SizedBox(height: 10),
                    Text(
                      kategoriler[index]['baslik'],
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}