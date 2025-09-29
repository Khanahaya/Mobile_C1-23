import 'package:flutter/material.dart';

void main() {
  runApp(SneakerCatalogApp());
}

class SneakerCatalogApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Katalog Sneaker',
      theme: ThemeData(primarySwatch: Colors.deepPurple, fontFamily: 'Roboto'),
      home: SneakerHomePage(),
    );
  }
}

class SneakerHomePage extends StatelessWidget {
  final List<Sneaker> sneakers = [
    Sneaker(
      name: 'Air Force 1',
      brand: 'Nike',
      size: 42,
      price: 1500000,
      stock: true,
      description: 'CLASSIC WHITE',
      imagePath: 'images/sepatu1.png',
    ),
    Sneaker(
      name: 'Yeezy 350',
      brand: 'Adidas',
      size: 43,
      price: 3000000,
      stock: false,
      description: 'LIMITED EDITION',
      imagePath: 'images/sepatu2.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Katalog Sneakers'),
        centerTitle: true,
        elevation: 6,
        backgroundColor: const Color.fromARGB(
          255,
          95,
          151,
          187,
        ), // ubah warna di sini
      ),
      body: ListView.builder(
        itemCount: sneakers.length,
        itemBuilder: (context, index) {
          final sneaker = sneakers[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              title: Text(
                '${sneaker.brand} - ${sneaker.name}',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Size: ${sneaker.size}'),
                  Text('Harga: Rp ${sneaker.price}'),
                  Text('Stok: ${sneaker.stock == true ? "Tersedia" : "Habis"}'),
                  Text('Deskripsi: ${sneaker.description}'),
                ],
              ),
              trailing: Image.asset(
                sneaker.imagePath ?? 'images/default.png',
                width: 100,
                fit: BoxFit.contain,
              ),
            ),
          );
        },
      ),
    );
  }
}

class Sneaker {
  String? name;
  String? brand;
  int? size;
  int? price;
  bool? stock;
  String? description;
  String? imagePath;

  Sneaker({
    this.name,
    this.brand,
    this.size,
    this.price,
    this.stock,
    this.description,
    this.imagePath,
  });
}
