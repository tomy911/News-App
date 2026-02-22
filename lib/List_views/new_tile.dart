import 'package:flutter/material.dart';
import 'package:mynewsapp/models/articles_model.dart';

class NewTile extends StatelessWidget {
  final ArticlesModel artical;
  const NewTile({Key? key, required this.artical}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Container(
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child:
                  artical.image != null && artical.image!.isNotEmpty
                      ? Image.network(
                        artical.image!,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.fill,
                      )
                      : Container(
                        decoration: BoxDecoration(color: Colors.grey),
                        height: 200,
                        width: double.infinity,
                        child: Center(
                          child: Text(
                            "image couldnot be showen",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
            ),
            Text(artical.title, style: TextStyle(fontWeight: FontWeight.bold)),
            Text(
              artical.description ?? '',
              style: TextStyle(
                color: Colors.grey,
                overflow: TextOverflow.ellipsis,
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
