import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 17, 111, 235),
        ),
      ),
      home: const MyHomePage(title: 'biodataku'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Stack(
        children: [
          // Background full screen
          Positioned.fill(
            child: Image.asset(
              'assets/anime.jpg',
              fit: BoxFit.cover,
            ),
          ),
          
          // Konten utama di tengah
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Foto profil bulat
                ClipOval(
                  child: Image.asset(
                    'assets/gambar.jpeg',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Teks biodata
                Text(
                  'M Gibran',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),

                Text(
                  'Umur: 16 tahun',
                  style: const TextStyle(fontSize: 20, color: Colors.white),
                ),
                 Text(
                  'Kelas: XI PPL !',
                  style: const TextStyle(fontSize: 20, color: Colors.white),
                ),
                Text(
                  'Hobi: Coding & membaca komik',
                  style: const TextStyle(fontSize: 20, color: Colors.white),
                ),
                 Text(
                  'Moto: Terus  Hidup',
                  style: const TextStyle(fontSize: 20, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
