abstract class PostEvent {}

/// Evento para buscar posts e imagens iniciais
class FetchPosts extends PostEvent {}

/// Evento para buscar mais posts
class FetchMorePosts extends PostEvent {}

/// Evento para buscar mais imagens
class FetchMorePictures extends PostEvent {}
