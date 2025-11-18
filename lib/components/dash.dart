import 'dart:async';
import 'dart:ui';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame2/bloc/game/cubit/game_cubit.dart';
import 'package:flame2/components/hidden_coin.dart';
import 'package:flame2/components/pipe_component.dart';
import 'package:flame2/game/flappy_dash_game.dart';
import 'package:flame_bloc/flame_bloc.dart';

class Dash extends PositionComponent
    with
        CollisionCallbacks,
        HasGameReference<FlappyDashGame>,
        FlameBlocReader<GameCubit, GameState> {
  Dash()
    : super(
        position: Vector2(0, 0),
        size: Vector2(40, 40),
        anchor: Anchor.center,
        priority: 10,
      );

  late Sprite _dashSprite;
  final Vector2 _gravity = Vector2(0, 1000);
  Vector2 _velocity = Vector2(0, 0);
  final Vector2 _jumpForce = Vector2(0, -350);

  // bool _gravityEnabled = false;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _dashSprite = await Sprite.load('sanam.png');
    debugMode = false;
    final radius = size.x / 2;
    final center = size / 2;
    add(
      CircleHitbox(
        radius: radius * 0.8,
        position: center * 1.1,
        anchor: Anchor.center,
      ),
    );
  }

  @override
  void update(double dt) async {
    super.update(dt);
    // if (_gravityEnabled) {
    if (bloc.state.currentPlayingState != PlayingState.playing) {
      return;
    }
    _velocity += _gravity * dt;
    position += _velocity * dt;

    // }
  }

  void jump() {
    // if (!_gravityEnabled) {
    //   _gravityEnabled = true;
    // }
    if (bloc.state.currentPlayingState != PlayingState.playing) {
      return;
    }
    _velocity = _jumpForce;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    _dashSprite.render(canvas, size: size);
  }

  @override
  void onCollision(Set<Vector2> points, PositionComponent other) {
    super.onCollision(points, other);
    if (bloc.state.currentPlayingState != PlayingState.playing) {
      return;
    }

    if (other is HiddenCoin) {
      bloc.increaseScore();
      other.removeFromParent();
    }
    if (other is PipeComponent) {
      bloc.gameOver();
    }
  }
}
