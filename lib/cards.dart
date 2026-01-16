import 'package:electro_world/Product_details_page.dart';
import 'package:flutter/material.dart';

class CardsData {
  final String title;
  final String description;
  final String image;
  final double price;

  CardsData({
    required this.title,
    required this.description,
    required this.image,
    required this.price,
  });
}

List<CardsData> cardsList = [
  CardsData(
    title: 'Galaxy S24 Ultra',
    description: 'Latest model',
    image: 'images/1.jfif',
    price: 999.99,
  ),
  CardsData(
    title: 'OnePlus 12',
    description: 'Latest model',
    image: 'images/3.jfif',
    price: 899.99,
  ),
  CardsData(
    title: 'Google Pixel 8 Pro',
    description: 'Latest model',
    image: 'images/4.jfif',
    price: 850.99,
  ),
  CardsData(
    title: 'Sony Xperia 1 V',
    description: 'Latest model',
    image: 'images/5.jfif',
    price: 799.99,
  ),
  CardsData(
    title: 'Huawei P60 Pro',
    description: 'Latest model',
    image: 'images/6.jfif',
    price: 750.99,
  ),
  CardsData(
    title: 'Samsung Galaxy S24 Ultra',
    description: 'Latest model',
    image: 'images/7.jfif',
    price: 999.99,
  ),
  CardsData(
    title: 'iPhone 15 Pro Max',
    description: 'Latest model',
    image: 'images/8.jfif',
    price: 1099.99,
  ),
  CardsData(
    title: 'Samsung Galaxy Z Fold 5',
    description: 'Foldable phone',
    image: 'images/9.jfif',
    price: 1299.99,
  ),
  CardsData(
    title: 'Google Pixel 8',
    description: 'Flagship phone',
    image: 'images/10.jfif',
    price: 849.99,
  ),
  CardsData(
    title: 'Xiaomi 14 Pro',
    description: 'High-end smartphone',
    image: 'images/11.jfif',
    price: 799.99,
  ),
  CardsData(
    title: 'Oppo Find X6 Pro',
    description: 'Latest model',
    image: 'images/12.jfif',
    price: 749.99,
  ),
  CardsData(
    title: 'Sony Xperia 1 VI',
    description: 'Flagship model',
    image: 'images/13.jfif',
    price: 999.99,
  ),
  CardsData(
    title: 'Samsung Galaxy A74',
    description: 'Mid-range phone',
    image: 'images/14.jpg',
    price: 599.99,
  ),
];

class Cards extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;
  final double price;

  const Cards({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsPage(
              title: title,
              description: description,
              imageUrl: imageUrl,
              price: price,
            ),
          ),
        );
      },
      child: Card(
        elevation: 4,
        margin: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.asset(
                imageUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                '\$${price.toStringAsFixed(2)}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
