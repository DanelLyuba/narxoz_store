import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'product_image.dart';

/// Карусель фотографий товара (PageView) с точками-индикаторами.
class ImageCarousel extends StatefulWidget {
  const ImageCarousel({super.key, required this.images, required this.heroTag});

  final List<String> images;

  /// Первая фотография «прилетает» из карточки каталога (Hero-анимация).
  final String heroTag;

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.images.isEmpty ? const [''] : widget.images;

    return AspectRatio(
      aspectRatio: 4 / 3,
      child: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: images.length,
            onPageChanged: (index) => setState(() => _page = index),
            itemBuilder: (context, index) {
              final image = ProductImage(url: images[index], fit: BoxFit.contain);
              // Фото товара — на белом фоне, как на сайте.
              return ColoredBox(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: index == 0
                      ? Hero(tag: widget.heroTag, child: image)
                      : image,
                ),
              );
            },
          ),
          if (images.length > 1)
            Positioned(
              left: 0,
              right: 0,
              bottom: 12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < images.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: i == _page ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == _page ? AppColors.navy : AppColors.border,
                                              ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
