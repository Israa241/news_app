import 'dart:math';

import 'package:flutter/material.dart';
import 'package:news_app/models/Article_model.dart';
import 'package:news_app/services/web_view_service.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NewsTile extends StatelessWidget {
  const NewsTile({super.key, required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (Builder) {
              return article.url == null
                  ? Text('Opps there was an error')
                  : WebViewArticle(url: article.url!);
            },
          ),
        );
      },
      child: Column(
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
      ),
    );
  }
}
