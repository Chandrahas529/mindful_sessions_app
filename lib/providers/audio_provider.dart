import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class AudioProvider extends ChangeNotifier {

  final AudioPlayer _player = AudioPlayer();

  int _position = 0;
  int _duration = 0;

  int get position => _position;
  int get duration => _duration;

  bool get isPlaying => _player.playing;

  AudioProvider() {

    /// listen to position changes
    _player.positionStream.listen((pos) {
      _position = pos.inSeconds;
      notifyListeners();
    });

    /// listen to duration
    _player.durationStream.listen((dur) {
      if (dur != null) {
        _duration = dur.inSeconds;
        notifyListeners();
      }
    });

    _player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        _player.seek(Duration.zero);
        _player.pause();
        notifyListeners();
        if (_onComplete != null) _onComplete!();
      }
    });

      /// listen to play state
    _player.playerStateStream.listen((state) {
      notifyListeners();
    });
  }

  Future<void> setAudio(String path) async {
    await _player.setAsset(path);
  }

  Future<void> play() async {
    await _player.play();
  }

  Future<void> pause() async {
    await _player.pause();
  }

  Future<void> stop() async {
    await _player.stop();
  }

  Future<void> seek(int seconds) async {
    await _player.seek(Duration(seconds: seconds));
  }

  VoidCallback? _onComplete;
  void setOnComplete(VoidCallback callback) {
    _onComplete = callback;
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}