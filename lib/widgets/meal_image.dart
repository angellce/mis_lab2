import 'package:flutter/material.dart';

class MealImage extends StatelessWidget {
  final String url;
  final BoxFit fit;

  const MealImage({super.key, required this.url, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: fit,
      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
      errorBuilder: (context, error, stackTrace) =>
          const Center(child: Icon(Icons.restaurant, size: 40)),
    );
  }
}