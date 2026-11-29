import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_state.dart';
import 'models/movie.dart';
import 'screens/home_screen.dart';
import 'screens/movies_screen.dart';
import 'screens/movie_screen.dart';
import 'screens/session_screen.dart';
import 'screens/tickets_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/login_screen.dart';
import 'screens/admin_screen.dart';
import 'screens/seats_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

String getDate(GoRouterState state) {
  final date = state.uri.queryParameters['date'];

  if (date == '2026-12-25') {
    return date!;
  }

  return '2026-12-24';
}

final router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/movies',
  refreshListenable: appState,
  redirect: (context, state) {
    final path = state.uri.path;

    final protected =
        path == '/tickets' || path == '/admin' || path.endsWith('/seats');

    if (protected && !appState.isLoggedIn) {
      return '/login?from=${Uri.encodeComponent(state.uri.toString())}';
    }

    if (path == '/admin' && !appState.isAdmin) {
      return '/movies';
    }

    if (path == '/login' && appState.isLoggedIn) {
      return state.uri.queryParameters['from'] ?? '/profile';
    }

    return null;
  },
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('Помилка')),
    body: Center(
      child: ElevatedButton(
        onPressed: () => context.go('/movies'),
        child: const Text('Сторінку не знайдено. До афіші'),
      ),
    ),
  ),
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/admin', builder: (context, state) => const AdminScreen()),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return HomeScreen(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/movies',
              builder: (context, state) {
                return MoviesScreen(date: getDate(state));
              },
              routes: [
                GoRoute(
                  path: ':movieId',
                  redirect: (context, state) {
                    final id = state.pathParameters['movieId'];

                    if (!movies.any((movie) => movie.id == id)) {
                      return '/not-found';
                    }

                    return null;
                  },
                  builder: (context, state) {
                    return MovieScreen(
                      movieId: state.pathParameters['movieId']!,
                      date: getDate(state),
                    );
                  },
                  routes: [
                    GoRoute(
                      path: 'session/:sessionId',
                      redirect: (context, state) {
                        final id = state.pathParameters['sessionId'];
                        final movieId = state.pathParameters['movieId'];

                        if (!sessions.any(
                          (session) =>
                              session.id == id && session.movieId == movieId,
                        )) {
                          return '/not-found';
                        }

                        return null;
                      },
                      builder: (context, state) {
                        return SessionScreen(
                          sessionId: state.pathParameters['sessionId']!,
                        );
                      },
                      routes: [
                        GoRoute(
                          path: 'seats',
                          parentNavigatorKey: rootNavigatorKey,
                          builder: (context, state) => const SeatsScreen(),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/tickets',
              builder: (context, state) => const TicketsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
