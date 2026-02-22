import 'package:flutter/material.dart';
import 'package:mynewsapp/List_views/new_tile.dart';
import 'package:mynewsapp/models/articles_model.dart';

class NewtileListview extends StatelessWidget {
  const NewtileListview({super.key, required this.articles});
  final List<ArticlesModel> articles;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return NewTile(artical: articles[index]);
      }, childCount: articles.length),
    );
  }
}
