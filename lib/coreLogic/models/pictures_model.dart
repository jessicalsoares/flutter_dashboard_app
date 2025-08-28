///dados de imagens
class Picture {
  final int albumId;
  final int id;
  final String title;
  final String url;
  final String thumbnailUrl;

  Picture({
    required this.albumId,
    required this.id,
    required this.title,
    required this.url,
    required this.thumbnailUrl,
  });

  /// Cria uma instância de Picture a partir de um JSON
  /// Usa o id para gerar URLs de imagem e thumbnail
  factory Picture.fromJson(Map<String, dynamic> json) {
    final int pictureId = json['id'] as int;

    return Picture(
      albumId: json['albumId'] as int,
      id: pictureId,
      title: json['title'] as String,
      url: 'https://picsum.photos/seed/$pictureId/600',
      thumbnailUrl: 'https://picsum.photos/seed/$pictureId/150',
    );
  }
}
