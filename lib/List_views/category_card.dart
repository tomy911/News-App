import 'package:flutter/material.dart';
import 'package:mynewsapp/models/card_model.dart';

class category_card extends StatelessWidget {
  const category_card({super.key, required this.card});
  final card_model card;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage(card.image),
            fit: BoxFit.cover,
          ),
        ),
        height: 100,
        width: 160,
        child: Center(
          child: Text(
            card.name,
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    );
  }
}
