import 'package:flutter/material.dart';

void main() {
  runApp(const HitungVolumeApp());
}

class HitungVolumeApp extends StatelessWidget {
  const HitungVolumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Mobile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanKalkulator(judul: 'Kalkulator Bangun Ruang'),
      debugShowCheckedModeBanner: false, 
    );
  }
}

class HalamanKalkulator extends StatefulWidget {
  const HalamanKalkulator({super.key, required this.judul});
  final String judul;

  @override
  State<HalamanKalkulator> createState() => _HalamanKalkulatorState();
}

class _HalamanKalkulatorState extends State<HalamanKalkulator> {
  TextEditingController inputSatu = TextEditingController();
  TextEditingController inputDua = TextEditingController();
  
  String teksHasil = "Isi nilai di atas lalu klik tombol hitung."; 

  void hitungKubus() {
    double sisi = double.tryParse(inputSatu.text) ?? 0;
    double hasil = sisi * sisi * sisi;
    setState(() {
      teksHasil = "Volume Kubus = $hasil";
    });
  }

  void hitungTabung() {
    double r = double.tryParse(inputSatu.text) ?? 0;
    double t = double.tryParse(inputDua.text) ?? 0;
    double hasil = 3.14 * r * r * t;
    setState(() {
      teksHasil = "Volume Tabung = $hasil";
    });
  }

  void hitungKerucut() {
    double r = double.tryParse(inputSatu.text) ?? 0;
    double t = double.tryParse(inputDua.text) ?? 0;
    double hasil = (1.0 / 3.0) * 3.14 * r * r * t;
    setState(() {
      teksHasil = "Volume Kerucut = $hasil";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.judul),
        centerTitle: true,
      ),
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            TextField(
              controller: inputSatu,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Nilai Sisi / Jari-jari",
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 15),
            TextField(
              controller: inputDua,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Nilai Tinggi (Khusus Tabung/Kerucut)",
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: hitungKubus, child: const Text("Hitung Volume Kubus")),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: hitungTabung, child: const Text("Hitung Volume Tabung")),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: hitungKerucut, child: const Text("Hitung Volume Kerucut")),
            ),
            const SizedBox(height: 40),
            Text(
              teksHasil,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}