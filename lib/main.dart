import 'package:flutter/material.dart';
import 'package:mynewsapp/viwes/Home_view.dart';

void main() {
  runApp(const News());
}

class News extends StatelessWidget {
  const News({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home_view());
  }
}
