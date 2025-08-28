import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../coreLogic/models/post_model.dart';

/// Lista de posts em formato de grid adaptativo.
/// O número de colunas se ajusta com base na largura do ecrã.
class PostList extends StatelessWidget {
  final List<Post> posts;
  final bool hasReachedMax;

  const PostList({
    super.key,
    required this.posts,
    required this.hasReachedMax,
  });

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder nos dá a largura disponível para construir o widget.
    return LayoutBuilder(
      builder: (context, constraints) {
        // Decide o número de colunas com base na largura do ecrã.
        final int crossAxisCount;
        if (constraints.maxWidth > 1100) {
          crossAxisCount = 4; // Para ecrãs muito largos
        } else if (constraints.maxWidth > 750) {
          crossAxisCount = 3; // Para ecrãs médios
        } else {
          crossAxisCount = 2; // Para ecrãs estreitos
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.0, 
          ),
          /// Se ainda não chegou no limite, adiciona 1 para exibir o loader
          itemCount: hasReachedMax ? posts.length : posts.length + 1,
          itemBuilder: (context, index) {
            if (index >= posts.length) {
              return const Center(child: CircularProgressIndicator(color: Colors.white));
            }

            /// Exibe o post: título e corpo
            final post = posts[index];
            return Card(
              margin: EdgeInsets.zero,
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.title,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Text(
                        post.body,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.grey[700],
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 5,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
