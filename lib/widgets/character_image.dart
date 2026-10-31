import 'package:flutter/material.dart';

// widget pour afficher l'image du personnage
class CharacterImage extends StatelessWidget {
  const CharacterImage({super.key, required this.url, this.height = 300});

  final String url;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      height: height,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return SizedBox(
          height: height,
          child: const Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => SizedBox(
        height: height,
        child: const Center(
          child: Icon(Icons.broken_image, color: Colors.white, size: 64),
        ),
      ),
    );
  }
}
