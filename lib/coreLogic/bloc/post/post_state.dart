import '../../models/post_model.dart';
import '../../models/pictures_model.dart';

/// Estados possíveis do carregamento de posts e imagens
abstract class PostState {}

/// Estado inicial: antes de qualquer ação
class PostInitial extends PostState {}

/// Estado de carregamento: fetch em andamento
class PostLoading extends PostState {}

/// Estado de sucesso: posts e imagens carregados
class PostSuccess extends PostState {
  final List<Picture> pictures;
  final List<Post> posts;
  final bool hasReachedMax;
  final bool hasReachedMaxPictures;

  PostSuccess({
    required this.pictures,
    required this.posts,
    this.hasReachedMax = false,
    this.hasReachedMaxPictures = false,
  });

  /// Cria uma nova instância atualizando apenas os campos necessários
  PostSuccess copyWith({
    List<Picture>? pictures,
    List<Post>? posts,
    bool? hasReachedMax,
    bool? hasReachedMaxPictures,
  }) {
    return PostSuccess(
      pictures: pictures ?? this.pictures,
      posts: posts ?? this.posts,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      hasReachedMaxPictures:
          hasReachedMaxPictures ?? this.hasReachedMaxPictures,
    );
  }
}

/// Estado de erro: falha ao carregar os dados
class PostFailure extends PostState {
  final String error;
  PostFailure(this.error);
}
