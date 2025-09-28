

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Demo List View'),
          backgroundColor: Colors.amber,
        ),
        body: ListView(
          padding: const EdgeInsets.all(8),
          children: [
            listTile(Colors.blueAccent.shade400,
                Colors.blueAccent.shade400,
                'kehadiran',
                'presensi kehadiran kuliah',
                'assets/icon/student.png'),
            listTile(Colors.greenAccent.shade400,
                Colors.greenAccent.shade400,
                'jadwal',
                'jadwal perkuliahan',
                'assets/icon/time-watch-calendar.png'),
            listTile(Colors.redAccent.shade400,
                Colors.redAccent.shade400,
                'pengumuman',
                'Informasi terkait perkuliahan',
                'assets/icon/checklist.png'),
            listTile(Colors.purpleAccent.shade400,
                Colors.purpleAccent.shade400,
                'nilai',
                'Nilai Ujian dan Tugas',
                'assets/icon/best.png'),
            listTile(Colors.tealAccent.shade400,
                Colors.tealAccent.shade400,
                'Catatan',
                'Pengingat kegiatan perkuliahan',
                'assets/icon/student.png'),
          ],
        ),
      ),
    );
  }
}

Container listTile( Color warna,Color warnaAvatar, String judul, String Subjudul, String gambar){
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: ListTile(
      tileColor: warna,
      title: Text(
        judul,
        style: const TextStyle(fontSize: 16),
      ),
      leading: CircleAvatar(
        radius: 30,
        backgroundColor: warnaAvatar,
        child: Image.asset(
          gambar,
          width: 35,
          height: 35,
        ),
      ),
      trailing: Icon(
      Icons.star,
      color: Colors.orangeAccent.shade400),
    ),
  );
}
