import 'package:flame2/bloc/game/cubit/game_cubit.dart';
import 'package:flame2/main_game.dart';
import 'package:flame2/widgets/audio_helper.dart';
import 'package:flame2/widgets/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  await setupServiceLocator();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => GameCubit(getIt<AudioHelper>())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flappy Game',
        home: MainGame(),
      ),
    );
  }
}
