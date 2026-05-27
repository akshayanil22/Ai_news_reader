import 'package:flutter/material.dart';
import '../models/articles.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ArticleTile extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const ArticleTile({required this.article, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: article.urlToImage != ''
          ? CachedNetworkImage(
              imageUrl: article.urlToImage,
              width: 100,
              fit: BoxFit.cover,
              placeholder: (context, url) => const CircularProgressIndicator(),
            )
          : SizedBox.shrink(),
      title: Text(article.title),
      subtitle: Text(article.description,
          maxLines: 2, overflow: TextOverflow.ellipsis),
      onTap: onTap,
    );
  }
}
