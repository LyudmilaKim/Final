import 'package:flutter/material.dart';

class DessertImage extends StatelessWidget {
  const DessertImage({super.key, required this.url, this.fit = BoxFit.cover});

  final String url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    if (url.isEmpty) return _fallback(colors);

    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return ColoredBox(
          color: colors.surfaceContainerHighest,
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
      errorBuilder: (context, error, stackTrace) => _fallback(colors),
    );
  }

  Widget _fallback(ColorScheme colors) => ColoredBox(
        color: colors.surfaceContainerHighest,
        child: Center(
          child: Icon(Icons.cake_outlined, size: 48, color: colors.primary),
        ),
      );
}