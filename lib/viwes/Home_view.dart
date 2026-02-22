import 'package:flutter/material.dart';
import 'package:mynewsapp/List_views/category_listview.dart';
import 'package:mynewsapp/List_views/newtile_builder.dart';

class Home_view extends StatelessWidget {
  const Home_view({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("NewsApp")),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: CategoryListview()),
            SliverToBoxAdapter(child: SizedBox(height: 12)),
            newtile_builder(),
          ],
        ),
      ),
      // Column(
      //   children: [CategoryListview(), SizedBox(height: 12), NewtileListview()],
      // ),
    );
  }
}
