import 'package:flutter/material.dart';
import 'package:mynewsapp/List_views/category_card.dart';
import 'package:mynewsapp/models/card_model.dart';

class CategoryListview extends StatelessWidget {
  const CategoryListview({Key? key}) : super(key: key);
  final List<category_card> cards = const [
    category_card(
      card: card_model(image: "assets/business.avif", name: "Buissnes"),
    ),
    category_card(
      card: card_model(image: "assets/entertaiment.avif", name: "Entertaiment"),
    ),
    category_card(
      card: card_model(image: "assets/general.avif", name: "General"),
    ),
    category_card(
      card: card_model(image: "assets/health.avif", name: "Health"),
    ),
    category_card(
      card: card_model(image: "assets/science.avif", name: "Science"),
    ),
    category_card(
      card: card_model(image: "assets/sports.avif", name: "Sports"),
    ),
    category_card(
      card: card_model(image: "assets/technology.jpeg", name: "Technology"),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cards.length,
        itemBuilder: (context, index) {
          return cards[index];
        },
      ),
    );
  }
}
