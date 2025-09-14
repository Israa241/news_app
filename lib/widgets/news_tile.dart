import 'dart:math';

import 'package:flutter/material.dart';
import 'package:news_app/models/Article_model.dart';

class NewsTile extends StatelessWidget {
  const NewsTile({super.key, required this.article});

  final ArticleModel article;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: article.img != null
              ? Image.network(
                  article.img!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover, // ?
                )
              : Image.asset('assets/general.jpg'),
        ),
        Text(
          article.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis, //
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          article.subTitle ?? '',
          maxLines: 2,
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ],
    );
  }
}
