import 'dart:async';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:just_audio/just_audio.dart';
import 'package:audio_session/audio_session.dart';
import 'package:rxdart/rxdart.dart';
import '../seek_bar.dart'; // Make sure this path is correct

class VoiceNoteWidget extends StatefulWidget {
  const VoiceNoteWidget({super.key, required this.url, this.width = 200});
  final String url;
  final double width;

  @override
  State<VoiceNoteWidget> createState() => _VoiceNoteWidgetState();
}

class _VoiceNoteWidgetState extends State<VoiceNoteWidget>
    with WidgetsBindingObserver {
  final _player = AudioPlayer();
  bool _isLoading = true;
  String? _errorMessage;
  bool _isPlaying = false;

  StreamSubscription<PlayerState>? _playerStateSub;
  int _retryCount = 0;
  static const int _maxRetries = 3;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    if (widget.url.isEmpty) {
      if (!mounted) return;
      setState(() => _errorMessage = "No audio URL provided");
      return;
    }
    if (_retryCount >= _maxRetries) {
      if (!mounted) return;
      setState(() =>
          _errorMessage = "Failed to load audio after $_maxRetries attempts");
      return;
    }
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration.speech());

      _playerStateSub?.cancel(); // Avoid duplicate listeners
      _playerStateSub = _player.playerStateStream.listen((playerState) {
        if (!mounted) return;
        setState(() {
          _isPlaying = playerState.playing;
        });
        if (playerState.processingState == ProcessingState.completed) {
          _player.seek(Duration.zero);
        }
      });

      await _player.setAudioSource(AudioSource.uri(Uri.parse(widget.url)));
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _retryCount = 0; // Reset retry counter
      });
    } on PlayerException catch (e) {
      await _handleLoadError("Error loading audio: ${e.message}");
    } catch (e) {
      await _handleLoadError("Unexpected error: $e");
    }
  }

  Future<void> _handleLoadError(String message) async {
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _errorMessage = message;
    });

    if (_retryCount < _maxRetries) {
      _retryCount++;
      debugPrint("Retry $_retryCount of $_maxRetries after error: $message");
      await Future.delayed(const Duration(seconds: 2)); // Small backoff
      if (mounted) {
        await _initializePlayer();
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _playerStateSub?.cancel();
    _player.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _player.pause();
    }
  }

  Stream<PositionData> get _positionDataStream =>
      Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
        _player.positionStream,
        _player.bufferedPositionStream,
        _player.durationStream,
        (position, bufferedPosition, duration) => PositionData(
          position,
          bufferedPosition,
          duration ?? Duration.zero,
        ),
      );

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return Center(child: Text(_errorMessage!));
    }

    return StreamBuilder<PositionData>(
      stream: _positionDataStream,
      builder: (context, snapshot) {
        final positionData = snapshot.data;

        return Row(
          children: [
            IconButton(
              onPressed: () {
                _isPlaying ? _player.pause() : _player.play();
              },
              icon: Icon(
                _isPlaying ? FontAwesomeIcons.pause : FontAwesomeIcons.play,
              ),
              color: Theme.of(context).primaryColor,
            ),
            SizedBox(
              width: widget.width * 0.9,
              child: SeekBar(
                duration: positionData?.duration ?? Duration.zero,
                position: positionData?.position ?? Duration.zero,
                bufferedPosition:
                    positionData?.bufferedPosition ?? Duration.zero,
                onChangeEnd: _player.seek,
                isPlaying: _isPlaying,
              ),
            ),
            IconButton(
              onPressed: () {
                _player.stop();
                _player.seek(Duration.zero);
              },
              icon: const Icon(FontAwesomeIcons.stop),
              color: Colors.red,
            ),
          ],
        );
      },
    );
  }
}

/// Holds seek bar data
class PositionData {
  final Duration position;
  final Duration bufferedPosition;
  final Duration duration;

  PositionData(this.position, this.bufferedPosition, this.duration);
}
