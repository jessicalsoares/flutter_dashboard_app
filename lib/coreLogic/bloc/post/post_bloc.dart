import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/post_repository.dart';
import '../post/post_event.dart';
import 'post_state.dart';

/// BLoC responsável pelo gerenciamento de posts e imagens.
/// Controla carregamento inicial, paginação de posts e
/// carregamento incremental de imagens.
class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository _postRepository;

  PostBloc(this._postRepository) : super(PostInitial()) {
    on<FetchPosts>(_onFetchPosts);
    on<FetchMorePosts>(_onFetchMorePosts);
    on<FetchMorePictures>(_onFetchMorePictures);
  }

  /// Busca inicial de posts e imagens do dashboard
  void _onFetchPosts(FetchPosts event, Emitter<PostState> emit) async {
    emit(PostLoading());
    try {
      final (pictures, posts) = await _postRepository.fetchDashboardData();
      emit(PostSuccess(pictures: pictures, posts: posts));
    } catch (e) {
      emit(PostFailure(e.toString()));
    }
  }

  /// Paginação: busca mais posts
  void _onFetchMorePosts(FetchMorePosts event, Emitter<PostState> emit) async {
    final currentState = state;
    if (currentState is PostSuccess && !currentState.hasReachedMax) {
      try {
        final newPosts = await _postRepository.fetchMorePosts(
          startIndex: currentState.posts.length,
        );

        if (newPosts.isEmpty) {
          emit(currentState.copyWith(hasReachedMax: true));
        } else {
          emit(
            currentState.copyWith(
              posts: currentState.posts + newPosts,
              hasReachedMax: false,
            ),
          );
        }
      } catch (e) {
        // Lidar com o erro, se necessário
      }
    }
  }

  /// Paginação: busca mais imagens
  void _onFetchMorePictures(
    FetchMorePictures event,
    Emitter<PostState> emit,
  ) async {
    final currentState = state;
    if (currentState is PostSuccess && !currentState.hasReachedMaxPictures) {
      try {
        final newPictures = await _postRepository.fetchMorePictures(
          startIndex: currentState.pictures.length,
        );

        if (newPictures.isEmpty) {
          emit(currentState.copyWith(hasReachedMaxPictures: true));
        } else {
          emit(
            currentState.copyWith(
              pictures: currentState.pictures + newPictures,
            ),
          );
        }
      } catch (e) {
        // Lidar com o erro
      }
    }
  }
}
