import 'package:equatable/equatable.dart';
import 'package:flame2/widgets/audio_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'game_state.dart';

class GameCubit extends Cubit<GameState> {
  GameCubit(this._audioHelper) : super(GameState());

  final AudioHelper _audioHelper;

  void startPlaying() {
    _audioHelper.playBackgroundAudio();
    emit(
      state.copyWith(
        currentPlayingState: PlayingState.playing,
        currentScore: 0,
      ),
    );
  }

  void increaseScore() {
    _audioHelper.playOnCoin();
    emit(state.copyWith(currentScore: state.currentScore + 1));
  }

  void gameOver() {
    _audioHelper.playGameOver();
    _audioHelper.stopBackgroundAudio();
    emit(
      state.copyWith(
        currentPlayingState: PlayingState.gameOver,
        currentScore: 0,
      ),
    );
  }

  void restartGame() {
    _audioHelper.stopGameOver();
    emit(
      state.copyWith(currentPlayingState: PlayingState.none, currentScore: 0),
    );
  }
}
