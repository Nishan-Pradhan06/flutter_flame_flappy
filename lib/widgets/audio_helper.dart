import 'package:flutter_soloud/flutter_soloud.dart';

class AudioHelper {
  late SoLoud _loud;
  SoundHandle? _playBackground;
  late AudioSource _backgroundAudio;

  late AudioSource _coinAudio;
  SoundHandle? _playCoin;
  late AudioSource _gameOverAudio;
  SoundHandle? _gameOver;

  Future<void> initialize() async {
    _loud = SoLoud.instance;
    if (_loud.isInitialized) {
      return;
    }
    await _loud.init();

    _coinAudio = await _loud.loadAsset('assets/audio/coin.mp3');
    _gameOverAudio = await _loud.loadAsset('assets/audio/game_over.mp3');
    _backgroundAudio = await _loud.loadAsset('assets/audio/background.mp3');
  }

  void playBackgroundAudio() async {
    _playBackground = await _loud.play(_backgroundAudio, looping: true);
  }

  void stopBackgroundAudio() {
    if (_playBackground == null) {
      return;
    }
    _loud.fadeVolume(_playBackground!, 0.0, Duration(milliseconds: 300));
    _loud.setProtectVoice(_playBackground!, true);
  }

  void playOnCoin() async {
    _playCoin = await _loud.play(_coinAudio, volume: 3);
    _loud.setProtectVoice(_playCoin!, true);
  }

  void playGameOver() async {
    _gameOver = await _loud.play(_gameOverAudio);
    _loud.setProtectVoice(_gameOver!, true);
  }

  void stopGameOver() {
    if (_gameOver == null) {
      return;
    }
    _loud.fadeVolume(_gameOver!, 0.0, Duration(milliseconds: 300));
    _loud.setProtectVoice(_gameOver!, true);
  }
}
