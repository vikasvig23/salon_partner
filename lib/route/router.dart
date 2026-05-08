// import 'package:flutter/widgets.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';

// final goRouterProvider = Provider<GoRouter>((ref) {
//   return GoRouter(
//     initialLocation: '/',
//     routes: [
//       GoRoute(
//         path: '/',
//         builder: (context, state) => const Salonauth(),
//       ),
//        GoRoute(
//         path: '/login',
//         builder: (context, state) => const Phonelogin(),
//       ),
//       GoRoute(
//         path: '/otp',
//        builder:(context, state) => const OtpVerify(),
//       ),
//       GoRoute(
//         path: '/location',
//        builder:(context, state) => const LocationScreen(),
//       ),

//       GoRoute(
//         path: '/home',
//         builder: (context, state) => const Bottomnav(),
//       ),
//     ],
//   );
// });