import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame2/widgets/audio_helper.dart';
import 'package:flame_bloc/flame_bloc.dart';
import '../bloc/game/cubit/game_cubit.dart';
import '../components/flappy_root_component.dart';
import '../widgets/service_locator.dart';

class FlappyDashGame extends FlameGame<FlappyDashWorld>
    with HasCollisionDetection {
  FlappyDashGame(this.gamecubit) : super(world: FlappyDashWorld());

  @override
  Future<void> onLoad() async {
    camera = CameraComponent.withFixedResolution(width: size.x, height: size.y);
    add(camera);
  }

  final GameCubit gamecubit;
}

class FlappyDashWorld extends World
    with HasGameReference<FlappyDashGame>, TapCallbacks {
  late FlappyDashRootComponent rootComponent;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    await getIt.get<AudioHelper>().initialize();
    add(
      FlameBlocProvider<GameCubit, GameState>(
        create: () => game.gamecubit,
        children: [rootComponent = FlappyDashRootComponent()],
      ),
    );
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    rootComponent.onTapDown(event);
  }
}
