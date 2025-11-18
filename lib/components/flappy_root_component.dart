import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame2/components/dash.dart';
import 'package:flame_bloc/flame_bloc.dart';

import '../bloc/game/cubit/game_cubit.dart';
import '../game/flappy_dash_game.dart';
import 'dash_parallax_component.dart';
import 'pipe_pairs_component.dart';

class FlappyDashRootComponent extends Component
    with
        HasGameReference<FlappyDashGame>,
        FlameBlocReader<GameCubit, GameState> {
  late Dash _dash;
  late PipePairsComponent _lastPipe;
  static const _pipeDistance = 300.0;
  late TextComponent _scoreText;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(DashParallaxBackground());
    add(_dash = Dash());
    _generatePipes(fromX: 200);
    game.camera.viewfinder.add(
      _scoreText = TextComponent(
        size: Vector2.all(40),
        position: Vector2(0, -(game.size.y / 2.4)),
        anchor: Anchor.center,
      ),
    );
  }

  void _generatePipes({int count = 5, double fromX = 0.0}) {
    for (var i = 0; i < count; i++) {
      const area = 800.0;

      final y = (Random().nextDouble() * area) - (area / 2);
      add(
        _lastPipe = PipePairsComponent(
          position: Vector2(fromX + (i * _pipeDistance), y),
        ),
      );
    }
  }

  void _removeOldPipes() {
    final pipes = children.whereType<PipePairsComponent>();
    if (pipes.length > 5) {
      final removeCount = pipes.length - 10;
      pipes.take(removeCount).forEach((pipe) {
        pipe.removeFromParent();
      });
    }
  }

  void onTapDown(TapDownEvent event) {
    _checkToStart();
    _dash.jump();
  }

  void _checkToStart() {
    if (bloc.state.currentPlayingState == PlayingState.none) {
      bloc.startPlaying();
    }
  }

  @override
  void update(double dt) {
    _scoreText.text = bloc.state.currentScore.toString();
    super.update(dt);
    if (_dash.x >= _lastPipe.x) {
      _generatePipes(fromX: _pipeDistance);
    }
    _removeOldPipes();
    game.camera.viewfinder.zoom = 1;
  }
}
