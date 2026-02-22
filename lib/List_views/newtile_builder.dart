import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mynewsapp/List_views/newtile_listview.dart';
import 'package:mynewsapp/models/articles_model.dart';
import 'package:mynewsapp/service/news_service.dart';

class newtile_builder extends StatefulWidget {
  const newtile_builder({super.key});

  @override
  State<newtile_builder> createState() => _newtile_builderState();
}

class _newtile_builderState extends State<newtile_builder> {
  var future;
  @override
  void initState() {
    super.initState();
    future = NewsService(Dio()).getResponce();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticlesModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return NewtileListview(articles: snapshot.data!);
        } else if (snapshot.hasError) {
          return Container(
            decoration: BoxDecoration(color: Colors.grey),
            height: 200,
            width: double.infinity,
            child: Center(
              child: Text(
                "image couldnot be showen",
                style: TextStyle(color: Colors.black),
              ),
            ),
          );
        } else {
          return SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }
}
