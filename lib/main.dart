import 'package:flutter/material.dart';

void main() =>
    runApp(const MaterialApp(home: Tugas(), debugShowCheckedModeBanner: false));

class Tugas extends StatefulWidget {
  const Tugas({super.key});
  @override
  State<Tugas> createState() => _TugasState();
}

class _TugasState extends State<Tugas> {
  final _key = GlobalKey<FormState>();

  Widget _input(String judul) {
    return TextFormField(
      decoration: InputDecoration(labelText: judul),
      validator: (isi) => isi!.isEmpty ? 'Wajib diisi' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.home),
        title: const Text('Tugas Flutter'),
        actions: [
          const Icon(Icons.search),

          PopupMenuButton(
            itemBuilder: (_) => [
              'Menu 1',
              'Menu 2',
              'Menu 3',
              'Menu 4',
            ].map((m) => PopupMenuItem(child: Text(m))).toList(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Container(
              height: 100,
              width: 150,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 8)],
              ),
              child: const Center(
                child: Text('Kotak', style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
          const SizedBox(height: 20),

          RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              text: 'Merah, ',
              style: TextStyle(color: Colors.red, fontSize: 18),
              children: [
                TextSpan(
                  text: 'Tebal, ',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: 'Miring',
                  style: TextStyle(
                    color: Colors.blue,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Form(
            key: _key,
            child: Column(
              children: [
                _input('Nama'),
                _input('NIM'),
                _input('Kelas'),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => _key.currentState!.validate(),
                  child: const Text('Simpan'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          OrientationBuilder(
            builder: (context, orientasi) {
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: orientasi == Orientation.portrait ? 2 : 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  Container(color: Colors.red, height: 50),
                  Container(color: Colors.yellow, height: 50),
                  Container(color: Colors.green, height: 50),
                  Container(color: Colors.purple, height: 50),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
