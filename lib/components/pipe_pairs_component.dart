import 'package:flame/components.dart';
import 'package:flame2/bloc/game/cubit/game_cubit.dart';
import 'package:flame2/components/hidden_coin.dart';
import 'package:flame2/components/pipe_component.dart';
import 'package:flame_bloc/flame_bloc.dart';

class PipePairsComponent extends PositionComponent
    with FlameBlocReader<GameCubit, GameState> {
  PipePairsComponent({
    required super.position,
    this.gap = 200.0,
    this.pipeSpeed = 100.0,
  });

  final double gap;
  final double pipeSpeed;
  @override
  Future<void> onLoad() async {
    await super.onLoad();
    debugMode = false;
    addAll([
      PipeComponent(isFlipped: true, position: Vector2(0, -gap / 2.5)),
      PipeComponent(isFlipped: false, position: Vector2(0, gap / 2.5)),
      HiddenCoin(position: Vector2(0, 0)),
    ]);
  }

  @override
  void update(double dt) {
    switch (bloc.state.currentPlayingState) {
      case PlayingState.paused:
      case PlayingState.gameOver:
      case PlayingState.none:
        break;
      case PlayingState.playing:
        position.x -= 100 * dt;
        break;
    }
    super.update(dt);
  }
}
