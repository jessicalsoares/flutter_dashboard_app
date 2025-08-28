import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'layouts/screens/login_screen.dart';
import 'layouts/screens/register_screen.dart';
import 'layouts/screens/dashboard_screen.dart';
import 'coreLogic/bloc/auth/auth_bloc.dart';
import 'coreLogic/bloc/auth/auth_state.dart';
import 'coreLogic/repository/auth_repository.dart';
import 'coreLogic/bloc/post/post_bloc.dart';
import 'coreLogic/repository/post_repository.dart';

void main() {
  /// Repositórios principais: acessa API/dados
  final authRepository = AuthRepository();
  final postRepository = PostRepository();

  /// Inicializa a aplicação passando os repositórios
  runApp(MyApp(authRepository: authRepository, postRepository: postRepository));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  final PostRepository postRepository;

  const MyApp({
    super.key,
    required this.authRepository,
    required this.postRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        /// Fornece o AuthBloc para toda a árvore do app
        BlocProvider<AuthBloc>(
          create: (context) => AuthBloc(authRepository: authRepository),
        ),

        /// Fornece o PostBloc responsável pelos posts e fotos
        BlocProvider<PostBloc>(create: (context) => PostBloc(postRepository)),
      ],
      child: Builder(
        builder: (context) {
          /// Configuração do GoRouter
          final GoRouter router = GoRouter(
            initialLocation: '/login',

            /// Redirecionamento automático baseado no estado de autenticação
            redirect: (BuildContext context, GoRouterState state) {
              final authState = context.read<AuthBloc>().state;
              final bool loggedIn = authState is AuthAuthenticated;
              final bool isLoggingIn =
                  state.matchedLocation == '/login' ||
                  state.matchedLocation == '/register';

              /// Se não estiver logado e tentar acessar rota protegida, vai para login
              if (!loggedIn && !isLoggingIn) {
                return '/login';
              }

              /// Se já estiver logado e tentar acessar login/register, vai para dashboard
              if (loggedIn && isLoggingIn) {
                return '/dashboard';
              }
              return null;
            },

            /// Definição das rotas principais
            routes: [
              GoRoute(
                path: '/login',
                builder: (context, state) => const LoginScreen(),
              ),
              GoRoute(
                path: '/register',
                builder: (context, state) => const RegisterScreen(),
              ),
              GoRoute(
                path: '/dashboard',
                builder: (context, state) {
                  /// Recupera o nome do usuário logado pelo AuthBloc
                  final authState = context.read<AuthBloc>().state;
                  final userName = authState is AuthAuthenticated
                      ? authState.userName
                      : 'User';
                  return DashboardScreen(userName: userName);
                },
              ),
            ],
          );

          /// Usa MaterialApp.router para integração com GoRouter
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Login App',
            routerConfig: router,
          );
        },
      ),
    );
  }
}
