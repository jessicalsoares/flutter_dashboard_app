import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../coreLogic/bloc/auth/auth_bloc.dart';
import '../../coreLogic/bloc/auth/auth_event.dart';
import '../../coreLogic/bloc/auth/auth_state.dart';
import '../../coreLogic/bloc/post/post_bloc.dart';
import '../../coreLogic/bloc/post/post_event.dart';
import '../../coreLogic/bloc/post/post_state.dart';
import '../../coreLogic/models/post_model.dart';
import '../../coreLogic/models/pictures_model.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/pictures_carousel.dart';
import '../widgets/post_list.dart';

/// Tela principal para o usuário autenticado
class DashboardScreen extends StatefulWidget {
  final String userName;
  const DashboardScreen({super.key, required this.userName});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _pageScrollController = ScrollController();
  final _picturesScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Carrega posts iniciais e adiciona listeners de scroll
    context.read<PostBloc>().add(FetchPosts());
    _pageScrollController.addListener(_onPageScroll);
    _picturesScrollController.addListener(_onPicturesScroll);
  }

  @override
  void dispose() {
    // Libera controladores de scroll
    _pageScrollController.dispose();
    _picturesScrollController.dispose();
    super.dispose();
  }

  /// Listener para scroll de posts
  void _onPageScroll() {
    if (!_pageScrollController.hasClients) return;
    final maxScroll = _pageScrollController.position.maxScrollExtent;
    final currentScroll = _pageScrollController.position.pixels;
    if (maxScroll - currentScroll <= 200) {
      final currentState = context.read<PostBloc>().state;
      if (currentState is PostSuccess && !currentState.hasReachedMax) {
        context.read<PostBloc>().add(FetchMorePosts());
      }
    }
  }

  /// Listener para scroll de imagens
  void _onPicturesScroll() {
    if (!_picturesScrollController.hasClients) return;
    final maxScroll = _picturesScrollController.position.maxScrollExtent;
    final currentScroll = _picturesScrollController.position.pixels;
    if (maxScroll - currentScroll <= 200) {
      final currentState = context.read<PostBloc>().state;
      if (currentState is PostSuccess && !currentState.hasReachedMaxPictures) {
        context.read<PostBloc>().add(FetchMorePictures());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        // Redireciona para login se usuário for deslogado
        if (state is AuthUnauthenticated) {
          context.go('/login');
        }
      },
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Cabeçalho do dashboard
                DashboardHeader(
                  userName: widget.userName,
                  onLogoutPressed: () => _showLogoutDialog(context),
                ),
                // Área principal
                Expanded(
                  child: BlocBuilder<PostBloc, PostState>(
                    builder: (context, state) {
                      if (state is PostInitial ||
                          (state is PostLoading && state is! PostSuccess)) {
                        return const Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        );
                      }
                      if (state is PostSuccess) {
                        return _buildSuccessUI(
                          state.pictures,
                          state.posts,
                          state.hasReachedMaxPictures,
                          state.hasReachedMax,
                        );
                      }
                      if (state is PostFailure) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Text(
                              'An error occurred while fetching data.\nPlease try again later.',
                              style: GoogleFonts.poppins(color: Colors.white70),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// UI quando dados foram carregados com sucesso
  Widget _buildSuccessUI(
    List<Picture> pictures,
    List<Post> posts,
    bool hasReachedMaxPictures,
    bool hasReachedMaxPosts,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<PostBloc>().add(FetchPosts());
      },
      child: SingleChildScrollView(
        controller: _pageScrollController,
        child: Center( 
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200), 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20, top: 20, bottom: 10),
                  child: Text(
                    "Recent Photos",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                PicturesCarousel(
                  pictures: pictures,
                  hasReachedMax: hasReachedMaxPictures,
                  controller: _picturesScrollController,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20, top: 24, bottom: 10),
                  child: Text(
                    "Latest Posts",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                PostList(posts: posts, hasReachedMax: hasReachedMaxPosts),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Mostra popup de confirmação de logout
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Logout',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          content: Text(
            'Are you sure you want to log out?',
            style: GoogleFonts.poppins(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: GoogleFonts.poppins(color: Colors.grey[600]),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                context.read<AuthBloc>().add(LogoutRequested());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A11CB),
                foregroundColor: Colors.white,
              ),
              child: Text('Logout', style: GoogleFonts.poppins()),
            ),
          ],
        );
      },
    );
  }
}
