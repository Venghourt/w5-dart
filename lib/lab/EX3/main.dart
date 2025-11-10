import 'package:flutter/material.dart';

enum Product {
  dart(
    'Dart', 
    'the best object language', 
    'assets/ex3/dart.png'
  ),
  flutter(
    'Flutter',
    'the best mobile widget library',
    'assets/ex3/flutter.png',
  ),
  firebase(
    'Firebase', 
    'the best cloud database', 
    'assets/ex3/firebase.png'
    );

  final String title;
  final String description;
  final String image;

  const Product(this.title, this.description, this.image);
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Products')),
        backgroundColor: Colors.blueAccent,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductCard(product: Product.dart),
                ProductCard(product: Product.flutter),
                ProductCard(product: Product.firebase),
            ]
           ),
          ),
        ), 
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Container(
          width: double.infinity,
          child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                child: Image.asset(
                  product.image,
                  width: 80,
                  height: 80,
                ),
              ),
              SizedBox(height: 10),
              Text(
                product.title, 
                style: TextStyle(
                  fontSize: 40, 
                  fontWeight: FontWeight.bold
                )
              ),
              SizedBox(height: 10),
              Text(
                product.description,
                style: TextStyle(
                  fontSize: 15, 
                  fontWeight: 
                  FontWeight.normal
                ),
              ),
            ]
          ),
        ),
      ),
    );
  }
}
