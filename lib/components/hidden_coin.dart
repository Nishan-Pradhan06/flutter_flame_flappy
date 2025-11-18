import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_lottie/flame_lottie.dart';

class HiddenCoin extends PositionComponent {
  HiddenCoin({required super.position})
    : super(anchor: Anchor.center, size: Vector2(80, 80));

  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();
    debugMode = false;

    // Load the Lottie animation
    final composition = await loadLottie(
      Lottie.asset('assets/images/coin.json'),
    );

    // Create and add the Lottie animation component
    final coinAnimation = LottieComponent(
      composition,
      size: size,
      repeating: false,
    );

    // Ensure the animation is positioned at (0,0) relative to parent
    coinAnimation.position = Vector2.zero();

    add(coinAnimation);

    final radius = size.x / 4;
    final center = size / 2;
    add(
      CircleHitbox(
        radius: radius,
        position: center,
        anchor: Anchor.center,
        collisionType: CollisionType.passive,
      ),
    );
  }
}
