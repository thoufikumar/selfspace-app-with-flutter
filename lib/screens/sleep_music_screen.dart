import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class SleepMusicScreen extends StatefulWidget {
  const SleepMusicScreen({Key? key}) : super(key: key);

  @override
  State<SleepMusicScreen> createState() => _SleepMusicScreenState();
}

class _SleepMusicScreenState extends State<SleepMusicScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  // --- MODIFICATION: Use a single map for the one song ---
  final Map<String, String> _song = {
    'title': 'Cosmic Journey', // You can change this title
    'artist': 'SelfSpace Mix', // You can change this artist name
    'file': 'interstellar.mp3',
  };

  @override
  void initState() {
    super.initState();
    // --- MODIFICATION: Set the player to loop the audio ---
    _audioPlayer.setReleaseMode(ReleaseMode.loop);
    _setupListeners();
  }

  void _setupListeners() {
    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() => _isPlaying = state == PlayerState.playing);
      }
    });

    _audioPlayer.onDurationChanged.listen((newDuration) {
      if (mounted) {
        setState(() => _duration = newDuration);
      }
    });

    _audioPlayer.onPositionChanged.listen((newPosition) {
      if (mounted) {
        setState(() => _position = newPosition);
      }
    });
  }

  void _playPause() async {
    if (_isPlaying) {
      await _audioPlayer.pause();
    } else {
      // Play the single song from assets
      await _audioPlayer.play(AssetSource(_song['file']!));
    }
  }

  String _formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191937),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white70),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const Icon(Icons.music_note, color: Color(0xFFDA7092), size: 150),
            const SizedBox(height: 32),
            Text(_song['title']!, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(_song['artist']!, style: const TextStyle(color: Colors.white70, fontSize: 16)),
            const SizedBox(height: 32),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                thumbColor: Colors.white,
                activeTrackColor: const Color(0xFFDA7092),
                inactiveTrackColor: Colors.white30,
              ),
              child: Slider(
                min: 0,
                max: _duration.inSeconds.toDouble(),
                value: _position.inSeconds.toDouble(),
                onChanged: (value) async {
                  final position = Duration(seconds: value.toInt());
                  await _audioPlayer.seek(position);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_formatTime(_position), style: const TextStyle(color: Colors.white70)),
                  Text(_formatTime(_duration - _position), style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // --- MODIFICATION: Removed Next/Previous buttons ---
            IconButton(
              icon: Icon(_isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded, color: Colors.white, size: 70),
              onPressed: _playPause,
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}