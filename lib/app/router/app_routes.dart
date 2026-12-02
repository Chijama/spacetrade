// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:moniepal/core/router/app_router.dart';
// import 'package:moniepal/core/router/transitions.dart';
// import 'package:moniepal/core/utils/typedef.dart';
// import 'package:moniepal/features/auth/domain/auth_controller.dart';
// import 'package:moniepal/features/auth/presentation/login_screen.dart';
// import 'package:moniepal/features/onboarding/presentation/app_walkthough_screen.dart';
// import 'package:moniepal/features/onboarding/presentation/splash_screen.dart';

// final routeRegistry = <AppRouteMeta>[
//   AppRouteMeta(
//     path: AppRouter.splashPath,
//     name: AppRouter.splashScreen,
//     builder: (_, __) => const SplashScreen(),
//   ),
//   AppRouteMeta(
//     path: AppRouter.appWalkthroughPath,
//     name: AppRouter.appWalkthroughScreen,
//     builder: (_, __) => const AppWalkthoughScreen(),
//     transitionBuilder: slideFromRightTransition,
//   ),
//   AppRouteMeta(
//     path: '/login',
//     name: 'Login',
//     builder: (_, __) => const LoginScreen(),
//     transitionBuilder: slideFromRightTransition,
//   ),
//   // Add more AppRouteMeta entries here
// ];

// class AppRouteMeta {
//   final String path;
//   final String? name;
//   final bool authRequired;
//   final Widget Function(BuildContext, GoRouterState) builder;
//   final CustomTransitionPageBuilder? transitionBuilder;

//   const AppRouteMeta({
//     required this.path,
//     required this.builder,
//     this.name,
//     this.authRequired = false,
//     this.transitionBuilder,
//   });
// }

// List<GoRoute> buildGoRoutes(Ref ref) {
//   return routeRegistry.map((meta) {
//     return GoRoute(
//       path: meta.path,
//       name: meta.name,
//       pageBuilder: (context, state) => CustomTransitionPage(
//         key: state.pageKey,
//         child: meta.builder(context, state), // 👈 pass state
//         transitionsBuilder: meta.transitionBuilder ??
//             (context, animation, secondary, child) =>
//                 FadeTransition(opacity: animation, child: child),
//       ),
//       redirect: (context, state) {
//         final auth = ref.read(authProvider);
//         if (meta.authRequired && !auth.isAuthenticated) return '/login';
//         return null;
//       },
//     );
//   }).toList();
// }
