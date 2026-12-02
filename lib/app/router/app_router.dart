// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';

// final routerProvider = Provider<GoRouter>((ref) {
//   return AppRouter.goRouter(ref);
// });

// class AppRouter {
//   static final GlobalKey<NavigatorState> rootNavigatorKey =
//       GlobalKey<NavigatorState>();

//   static GoRouter goRouter(Ref ref) {
//     return GoRouter(
//       navigatorKey: rootNavigatorKey,
//       initialLocation: splashPath,
//       routes: [
//         // StatefulShellRoute.indexedStack(
//         //   builder: (context, state, shell) =>
//         //       DashboardShell(navigationShell: shell),
//         //   branches: [
//         //     // StatefulShellBranch(
//         //     //   routes: [
//         //     //     GoRoute(
//         //     //       path: HomeScreen.routeName,
//         //     //       builder: (context, state) => const HomeScreen(),
//         //     //     ),
//         //     //   ],
//         //     // ),
//         //     // StatefulShellBranch(
//         //     //   routes: [
//         //     //     GoRoute(
//         //     //       path: ProfileScreen.routeName,
//         //     //       builder: (context, state) => const ProfileScreen(),
//         //     //     ),
//         //     //   ],
//         //     // ),
//         //     // StatefulShellBranch(
//         //     //   routes: [
//         //     //     GoRoute(
//         //     //       path: SettingsScreen.routeName,
//         //     //       builder: (context, state) => const SettingsScreen(),
//         //     //     ),
//         //     //   ],
//         //     // ),
//         //   ],
//         // ),

//         ...buildGoRoutes(ref),
//       ],
//     );
//   }

//   /// ROUTE NAME
//   static const splashScreen = 'splash';
//   static const appWalkthroughScreen = 'appWalkthrough';

//   /// ROUTE PATH
//   static const splashPath = '/';
//   static const appWalkthroughPath = '/appWalkthrough';
// }
