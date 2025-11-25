// lib/screens/now_playing_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import '../api/player_api.dart';
import '../models/track.dart';
import '../widgets/player_frame.dart';
import '../widgets/primary_button.dart';

class NowPlayingScreen extends StatefulWidget {
  const NowPlayingScreen({super.key});

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen> {
  int _currentIndex = 0;
  bool _isPlaying = false;
  Duration _position = Duration.zero;
  Timer? _timer;

  Track get currentTrack => mockTracks[_currentIndex];

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startFakeProgress() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!_isPlaying) return;
      setState(() {
        _position += const Duration(seconds: 1);
        if (_position >= currentTrack.duration) {
          _position = Duration.zero;
        }
      });
    });
  }

  Future<void> _handlePlayPressed() async {
    await PlayerApi.play();
    setState(() {
      _isPlaying = true;
    });
    _startFakeProgress();
  }

  Future<void> _handlePausePressed() async {
    await PlayerApi.pause();
    setState(() {
      _isPlaying = false;
    });
  }

  Future<void> _handleNextPressed() async {
    await PlayerApi.next();
    setState(() {
      _currentIndex = (_currentIndex + 1) % mockTracks.length;
      _position = Duration.zero;
      _isPlaying = true;
    });
    _startFakeProgress();
  }

  Future<void> _handlePrevPressed() async {
    await PlayerApi.prev();
    setState(() {
      _currentIndex =
          (_currentIndex - 1 + mockTracks.length) % mockTracks.length;
      _position = Duration.zero;
      _isPlaying = true;
    });
    _startFakeProgress();
  }

  @override
  Widget build(BuildContext context) {
    final track = currentTrack;
    final progress =
        track.duration.inSeconds == 0 ? 0.0 : _position.inSeconds / track.duration.inSeconds;

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/UI_image.jpg"),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
           Colors.black.withOpacity(0.45),  // darken for readability
           BlendMode.darken,
      ),
    ),
  ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Initial M',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.settings, color: Colors.white70),
                    onPressed: () {},
                  ),
                ],
              ),

              const SizedBox(height: 24),

              DragonFrame(
                child: Center(
                  child: Icon(
                    Icons.music_note,
                    color: Colors.white.withOpacity(0.8),
                    size: 64,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              Text(
                track.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                track.artist,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 24),

              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
                  overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
                  activeTrackColor: const Color(0xFF42A5F5),
                  inactiveTrackColor: Colors.white24,
                  thumbColor: const Color(0xFF64B5F6),
                ),
                child: Slider(
                  value: progress.clamp(0.0, 1.0),
                  onChanged: (_) {},
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatDuration(_position),
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                  Text(
                    _formatDuration(track.duration),
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  PrimaryIconButton(
                    icon: Icons.skip_previous_rounded,
                    onPressed: _handlePrevPressed,
                  ),
                  PrimaryIconButton(
                    icon: _isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    onPressed: _isPlaying
                        ? _handlePausePressed
                        : _handlePlayPressed,
                    isPrimary: true,
                  ),
                  PrimaryIconButton(
                    icon: Icons.skip_next_rounded,
                    onPressed: _handleNextPressed,
                  ),
                ],
              ),

              const Spacer(),

              const Text(
                'Backend at http://localhost:8080',
                style: TextStyle(color: Colors.white38, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
