// lib/layouts/widgets/post_list.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../coreLogic/models/post_model.dart';

/// Lista de posts em formato de grid.
/// Usado no dashboard para exibir título e corpo de cada post.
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
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      /// Evita scroll independente
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1, 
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
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              title: Text(
                post.title,
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  post.body,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[700]),
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}