import 'package:flutter/material.dart';
import 'package:tugas5/Model/modelmakanan.dart';
import 'package:tugas5/Screen/detailhalaman.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    // Membuat Objek data
    Makanan makanan = Makanan();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 249, 245, 3),
        title: Text("Daftar Menu Hari Akhir"),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: makanan.nama.length,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                title: Text(makanan.nama[index]),
                subtitle: Text(makanan.harga[index].toString()),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HalamanDetail(i: index),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
