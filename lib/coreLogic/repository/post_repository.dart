import 'package:dio/dio.dart';
import '../../coreLogic/models/post_model.dart';
import '../models/pictures_model.dart';

/// Repositório responsável por buscar posts e imagens da API
class PostRepository {
  final Dio _dio = Dio();
  static const _postLimit = 20;
  static const _pictureLimit = 10;

  /// Busca inicial de dados para o dashboard: posts, imagens
  Future<(List<Picture>, List<Post>)> fetchDashboardData() async {
    try {
      final response = await Future.wait([_fetchPictures(), _fetchPosts()]);

      final pictures = response[0] as List<Picture>;
      final posts = response[1] as List<Post>;

      return (pictures, posts);
    } on DioException catch (e) {
      throw Exception('Failed to load dashboard data: ${e.message}');
    }
  }

  /// Busca mais posts
  Future<List<Post>> fetchMorePosts({required int startIndex}) async {
    return _fetchPosts(startIndex: startIndex);
  }

  /// Busca mais imagens
  Future<List<Picture>> fetchMorePictures({required int startIndex}) async {
    return _fetchPictures(startIndex: startIndex);
  }

  /// Requisição à API para buscar imagens
  Future<List<Picture>> _fetchPictures({int startIndex = 0}) async {
    final response = await _dio.get(
      'https://jsonplaceholder.typicode.com/photos',
      queryParameters: {'_start': startIndex, '_limit': _pictureLimit},
    );
    final data = response.data as List;
    return data.map((json) => Picture.fromJson(json)).toList();
  }

  /// Requisição à API para buscar posts
  Future<List<Post>> _fetchPosts({int startIndex = 0}) async {
    final response = await _dio.get(
      'https://jsonplaceholder.typicode.com/posts',
      queryParameters: {'_start': startIndex, '_limit': _postLimit},
    );
    final data = response.data as List;
    return data.map((json) => Post.fromJson(json)).toList();
  }
}
