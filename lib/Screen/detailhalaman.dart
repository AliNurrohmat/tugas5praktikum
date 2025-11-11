import 'package:flutter/material.dart';
import 'package:tugas5/Model/modelmakanan.dart';

class HalamanDetail extends StatelessWidget {
  int i;
  HalamanDetail({super.key, required this.i});

  @override
  Widget build(BuildContext context) {
    Makanan makanan = Makanan();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 2, 253, 2),
        title: Text("Gambar Menu ${makanan.nama[i]}"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              makanan.gambar[i],
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            Text(
              makanan.nama[i],
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Harga: Rp. ${makanan.harga[i]}',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                makanan.deskripsi[i],
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
