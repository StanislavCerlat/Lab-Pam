import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme.dart';
import 'data/datasources/fitness_remote_data_source.dart';
import 'data/repositories/fitness_repository_impl.dart';
import 'domain/repositories/fitness_repository.dart';
import 'domain/usecases/get_feed.dart';
import 'domain/usecases/get_gym_details.dart';
import 'presentation/cubit/feed_cubit.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  // Aici "legăm" straturile: Data -> Domain. UI-ul primește doar use case-uri.
  final FitnessRepository repository =
      FitnessRepositoryImpl(FitnessRemoteDataSource());

  runApp(FitnessApp(repository: repository));
}

/// Permite scroll cu mouse-ul (util când rulezi în Chrome).
class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}

class FitnessApp extends StatelessWidget {
  final FitnessRepository repository;
  const FitnessApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => GetFeed(repository)),
        RepositoryProvider(create: (_) => GetGymDetails(repository)),
      ],
      child: BlocProvider(
        create: (context) => FeedCubit(context.read<GetFeed>())..load(),
        child: MaterialApp(
          scrollBehavior: AppScrollBehavior(),
          debugShowCheckedModeBanner: false,
          title: 'Fitness',
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: C.primary,
            scaffoldBackgroundColor: Colors.white,
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
