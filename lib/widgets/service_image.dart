import 'package:material_ui/material_ui.dart';

class ServiceImage extends StatelessWidget {
  const ServiceImage({
    required this.imageUrl,
    required this.icon,
    required this.backgroundColor,
    this.fit = BoxFit.cover,
    this.cacheWidth = 720,
    this.semanticLabel,
    super.key,
  });

  final String imageUrl;
  final IconData icon;
  final Color backgroundColor;
  final BoxFit fit;
  final int cacheWidth;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      fit: fit,
      cacheWidth: cacheWidth,
      semanticLabel: semanticLabel,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded || frame != null) {
          return child;
        }
        return _placeholder();
      },
      errorBuilder: (context, error, stackTrace) => _placeholder(),
    );
  }

  Widget _placeholder() {
    return ColoredBox(
      color: backgroundColor,
      child: Center(
        child: Icon(
          icon,
          size: 34,
          color: const Color(0xFF176B72).withValues(alpha: 0.6),
        ),
      ),
    );
  }
}
