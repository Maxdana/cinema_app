import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'models/movie.dart';
import 'screens/home_screen.dart';
import 'screens/movies_screen.dart';
import 'screens/movie_screen.dart';
import 'screens/session_screen.dart';
import 'screens/tickets_screen.dart';
import 'screens/profile_screen.dart';

String getDate(GoRouterState state) {
  final date = state.uri.queryParameters['date'];

  if (date == '2026-12-25') {
    return date!;
  }

  return '2026-12-24';
}

final router = GoRouter(
  initialLocation: '/movies',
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
