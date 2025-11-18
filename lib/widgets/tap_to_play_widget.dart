import 'package:flame2/bloc/game/cubit/game_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TapToPlayWidget extends StatelessWidget {
  const TapToPlayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<GameCubit>().startPlaying();
      },
      child: Container(
        decoration: BoxDecoration(color: Colors.black45),
        child: Center(
          child: Align(
            alignment: Alignment(0, 0.2),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0),
              child: Image.asset('assets/images/tap_to_play.png'),
            ),
          ),
        ),
      ),
    );
  }
}
