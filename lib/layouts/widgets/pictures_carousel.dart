import 'package:flutter/material.dart';
import '../../coreLogic/models/pictures_model.dart';

/// Um carrossel horizontal que exibe uma lista de imagens
/// Usado para mostrar fotos no dashboard com suporte a carregamento infinito
class PicturesCarousel extends StatelessWidget {
  final List<Picture> pictures;
  final bool hasReachedMax;
  final ScrollController controller;

  const PicturesCarousel({
    super.key,
    required this.pictures,
    required this.hasReachedMax,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        controller: controller,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),

        /// Se ainda não chegou no limite, adiciona 1 para exibir o loader
        itemCount: hasReachedMax ? pictures.length : pictures.length + 1,
        itemBuilder: (context, index) {
          if (index >= pictures.length) {
            return const SizedBox(
              width: 150,
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              ),
            );
          }
          final picture = pictures[index];
          return Container(
            width: 150,
            margin: const EdgeInsets.only(right: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                picture.thumbnailUrl,
                fit: BoxFit.cover,
                // Mostra loader enquanto a imagem ainda carrega
                loadingBuilder: (context, child, progress) => progress == null
                    ? child
                    : const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),

                /// Caso a imagem não carregue, mostra fallback
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFF2575FC).withOpacity(0.3),
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: Colors.white.withOpacity(0.5),
                      size: 40,
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
