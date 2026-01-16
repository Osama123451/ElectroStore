import 'package:electro_world/cards.dart';
import 'package:flutter/material.dart';

class MyStorePage extends StatelessWidget {
  const MyStorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu, color: Colors.white, size: 30),
        title: const Text(
          'My Store',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.tealAccent[700],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: cardsList.length,
        itemBuilder: (context, index) {
          final card = cardsList[index];
          return Cards(
            title: card.title,
            description: card.description,
            imageUrl: card.image,
            price: card.price,
          );
        },
      ),
    );
  }
}
