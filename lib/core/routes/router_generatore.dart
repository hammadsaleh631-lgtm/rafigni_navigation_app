import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rafigni_navigation_app/core/routes/app_router.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_bloc.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_state.dart';
import 'package:rafigni_navigation_app/presentation/auth/login/login_screen.dart';
import 'package:rafigni_navigation_app/presentation/auth/signin/signup_screen.dart';
import 'package:rafigni_navigation_app/presentation/auth/passworf_recovery/password_recovery_screen.dart';
import 'package:rafigni_navigation_app/presentation/home/home_screen.dart';
import 'package:rafigni_navigation_app/presentation/main_shell.dart';
import 'package:rafigni_navigation_app/presentation/search/search_screen.dart';
import 'package:rafigni_navigation_app/presentation/splash_screen/splash_screen.dart';
import 'package:rafigni_navigation_app/presentation/my_rides/my_rides_screen.dart';
import 'package:rafigni_navigation_app/presentation/inbox/inbox_screen.dart';
import 'package:rafigni_navigation_app/presentation/profile/profile_screen.dart';
import 'package:rafigni_navigation_app/presentation/inbox/chat_screen.dart';
import 'package:rafigni_navigation_app/presentation/rides/create_ride_screen.dart';
import 'package:rafigni_navigation_app/presentation/rides/ride_details_screen.dart';
import 'package:rafigni_navigation_app/presentation/profile/verification_screen.dart';
import 'package:rafigni_navigation_app/domain/entities/ride_entity.dart';

class RouterGeneratoreConfig {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static GoRouter goRouter = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRouter.splashScreen,
    redirect: (context, state) {
      final authState = context.read<AuthBloc>().state;
      final isAuthenticated = authState is AuthAuthenticated;
      final currentLocation = state.matchedLocation;

      // Allow splash screen always
      if (currentLocation == AppRouter.splashScreen) return null;

      // Auth screens list
      final authRoutes = [
        AppRouter.loginScreen,
        AppRouter.signUpScreen,
        AppRouter.passwordRecoveryScreen,
      ];
      final isOnAuthRoute = authRoutes.contains(currentLocation);

      // If not authenticated and not on auth route, redirect to login
      if (!isAuthenticated && !isOnAuthRoute) {
        return AppRouter.loginScreen;
      }

      // If authenticated and on auth route, redirect to home
      if (isAuthenticated && isOnAuthRoute) {
        return AppRouter.homeScreen;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRouter.splashScreen,
        name: AppRouter.splashScreen,
        pageBuilder: (context, state) => _buildPageWithTransition(
          key: state.pageKey,
          child: const SplashScreen(),
        ),
      ),
      // Auth Routes
      GoRoute(
        path: AppRouter.loginScreen,
        name: AppRouter.loginScreen,
        pageBuilder: (context, state) => _buildPageWithTransition(
          key: state.pageKey,
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: AppRouter.signUpScreen,
        name: AppRouter.signUpScreen,
        pageBuilder: (context, state) => _buildPageWithTransition(
          key: state.pageKey,
          child: const SignUpScreen(),
        ),
      ),
      GoRoute(
        path: AppRouter.passwordRecoveryScreen,
        name: AppRouter.passwordRecoveryScreen,
        pageBuilder: (context, state) => _buildPageWithTransition(
          key: state.pageKey,
          child: const PasswordRecoveryScreen(),
        ),
      ),
      // Search is a top-level route that opens above the shell
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRouter.searchScreen,
        name: AppRouter.searchScreen,
        pageBuilder: (context, state) => _buildPageWithTransition(
          key: state.pageKey,
          child: const SearchScreen(),
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRouter.chatScreen,
        name: AppRouter.chatScreen,
        pageBuilder: (context, state) {
          final extras = state.extra as Map<String, dynamic>?;
          return _buildPageWithTransition(
            key: state.pageKey,
            child: ChatScreen(
              otherUserId: extras?['userId'] ?? '',
              otherUserName: extras?['userName'] ?? 'Driver',
            ),
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRouter.createRideScreen,
        name: AppRouter.createRideScreen,
        pageBuilder: (context, state) => _buildPageWithTransition(
          key: state.pageKey,
          child: const CreateRideScreen(),
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRouter.rideDetails,
        name: AppRouter.rideDetails,
        builder: (context, state) {
          final ride = state.extra as RideEntity;
          return RideDetailsScreen(ride: ride);
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRouter.verificationScreen,
        name: AppRouter.verificationScreen,
        pageBuilder: (context, state) => _buildPageWithTransition(
          key: state.pageKey,
          child: const VerificationScreen(),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRouter.homeScreen,
                name: AppRouter.homeScreen,
                pageBuilder: (context, state) => _buildPageWithTransition(
                  key: state.pageKey,
                  child: const HomeScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/my-rides',
                name: 'myRides',
                pageBuilder: (context, state) => _buildPageWithTransition(
                  key: state.pageKey,
                  child: const MyRidesScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/inbox',
                name: 'inbox',
                pageBuilder: (context, state) => _buildPageWithTransition(
                  key: state.pageKey,
                  child: const InboxScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                pageBuilder: (context, state) => _buildPageWithTransition(
                  key: state.pageKey,
                  child: const ProfileScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );

  static CustomTransitionPage _buildPageWithTransition({
    required LocalKey key,
    required Widget child,
    Duration duration = const Duration(milliseconds: 600),
  }) {
    return CustomTransitionPage<void>(
      key: key,
      transitionDuration: duration,
      reverseTransitionDuration: const Duration(milliseconds: 400),
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: animation.drive(
                Tween<Offset>(
                  begin: const Offset(0, 0.015),
                  end: Offset.zero,
                ).chain(CurveTween(curve: Curves.easeOutCubic)),
              ),
              child: child,
            ),
          ),
    );
  }
}
