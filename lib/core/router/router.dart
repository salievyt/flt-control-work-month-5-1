import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:control_work1_month5/di/injection_container.dart' as di;
import 'package:control_work1_month5/ui/home/presentation/home_screen.dart';
import 'package:control_work1_month5/ui/detail/presentation/detail_screen.dart';
import 'package:control_work1_month5/ui/detail/bloc/detail_bloc.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'detail/:id',
          name: 'detail',
          builder: (context, state) {
            final productId = int.parse(state.pathParameters['id']!);
            return BlocProvider.value(
              value: di.sl<DetailBloc>(),
              child: DetailScreen(productId: productId),
            );
          },
        ),
      ],
    ),
  ],
);
