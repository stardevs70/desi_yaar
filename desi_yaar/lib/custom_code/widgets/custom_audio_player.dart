// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:just_audio/just_audio.dart';
import 'dart:typed_data';

class CustomAudioPlayer extends StatefulWidget {
  const CustomAudioPlayer({
    Key? key,
    required this.audioPath,
    this.width,
    this.height,
    required this.playIcon,
    required this.pauseIcon,
    required this.background,
    required this.borderRadius,
    required this.buttonBackground,
    required this.buttonBorderRadius,
    required this.inactiveAudioSliderColor,
    required this.activeAudioSliderColor,
    required this.fontSize,
    required this.textColor,
    required this.fontWeight, // now a double
  }) : super(key: key);

  /// URL or asset path to the audio
  final String audioPath;

  /// Overall widget size
  final double? width;
  final double? height;

  /// Play/pause icons as arbitrary Widgets
  final Widget playIcon;
  final Widget pauseIcon;

  /// Container styling
  final Color background;
  final double borderRadius;

  /// Play/pause button styling
  final Color buttonBackground;
  final double buttonBorderRadius;

  /// Slider colors
  final Color inactiveAudioSliderColor;
  final Color activeAudioSliderColor;

  /// Timestamp text style
  final double fontSize;
  final Color textColor;
  final double fontWeight; // numeric weight 100–900

  @override
  State<CustomAudioPlayer> createState() => _CustomAudioPlayerState();
}

class _CustomAudioPlayerState extends State<CustomAudioPlayer> {
  late AudioPlayer _audioPlayer;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  bool _isPlaying = false;
  bool _isDragging = false;
  double? _dragProgress;

  final List<double> _waveformHeights = [
    12,
    8,
    16,
    4,
    20,
    10,
    24,
    6,
    28,
    12,
    32,
    16,
    28,
    20,
    24,
    12,
    20,
    8,
    16,
    4,
    12,
    8,
    16,
    20,
    24,
    12,
    28,
    16,
    32,
    8,
  ];

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _initAudio();
    _setupListeners();
  }

  Future<void> _initAudio() async {
    try {
      await _audioPlayer.setUrl(widget.audioPath);
    } catch (e) {
      debugPrint('Audio init error: $e');
    }
  }

  void _setupListeners() {
    _audioPlayer.positionStream.listen((pos) {
      if (!_isDragging && mounted) setState(() => _position = pos);
    });
    _audioPlayer.durationStream.listen((dur) {
      if (dur != null && mounted) setState(() => _duration = dur);
    });
    _audioPlayer.playerStateStream.listen((state) {
      if (!mounted) return;
      setState(() => _isPlaying = state.playing);
      if (state.processingState == ProcessingState.completed) {
        _audioPlayer.seek(Duration.zero);
        _audioPlayer.pause();
        setState(() => _position = Duration.zero);
      }
    });
  }

  Future<void> _togglePlayPause() async {
    if (_isPlaying) {
      await _audioPlayer.pause();
    } else {
      if (_audioPlayer.processingState != ProcessingState.ready) {
        await _initAudio();
      }
      await _audioPlayer.play();
    }
  }

  Future<void> _seekToProgress(double progress) =>
      _audioPlayer.seek(_duration * progress);

  String _formatTime(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  FontWeight _mapWeight(double w) {
    switch (w.toInt()) {
      case 100:
        return FontWeight.w100;
      case 200:
        return FontWeight.w200;
      case 300:
        return FontWeight.w300;
      case 400:
        return FontWeight.w400;
      case 500:
        return FontWeight.w500;
      case 600:
        return FontWeight.w600;
      case 700:
        return FontWeight.w700;
      case 800:
        return FontWeight.w800;
      case 900:
        return FontWeight.w900;
      default:
        return FontWeight.normal;
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = _duration.inMilliseconds == 0
        ? 0.0
        : (_dragProgress ??
            _position.inMilliseconds / _duration.inMilliseconds);

    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? 80,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: widget.background,
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: Row(
        children: [
          // Play/Pause button
          Material(
            color: widget.buttonBackground,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(widget.buttonBorderRadius),
            ),
            child: InkWell(
              customBorder: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(widget.buttonBorderRadius),
              ),
              onTap: _togglePlayPause,
              splashColor: widget.activeAudioSliderColor.withOpacity(0.2),
              highlightColor: widget.activeAudioSliderColor.withOpacity(0.1),
              child: SizedBox(
                width: 48,
                height: 48,
                child: Center(
                  child: _isPlaying ? widget.pauseIcon : widget.playIcon,
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Current time label
          SizedBox(
            width: 50,
            child: Text(
              _formatTime(_dragProgress != null
                  ? _duration * _dragProgress!
                  : _position),
              style: TextStyle(
                fontSize: widget.fontSize,
                fontWeight: _mapWeight(widget.fontWeight),
                color: widget.textColor,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Waveform slider
          Expanded(
            child: LayoutBuilder(builder: (ctx, constraints) {
              final w = constraints.maxWidth;
              return GestureDetector(
                onHorizontalDragStart: (_) =>
                    setState(() => _isDragging = true),
                onHorizontalDragUpdate: (details) {
                  final box = ctx.findRenderObject() as RenderBox?;
                  if (box != null) {
                    final loc = box.globalToLocal(details.globalPosition);
                    final rel = (loc.dx / w).clamp(0.0, 1.0);
                    setState(() => _dragProgress = rel);
                  }
                },
                onHorizontalDragEnd: (_) async {
                  if (_dragProgress != null) {
                    await _seekToProgress(_dragProgress!);
                  }
                  setState(() {
                    _isDragging = false;
                    _dragProgress = null;
                  });
                },
                onTapDown: (d) async {
                  final box = ctx.findRenderObject() as RenderBox?;
                  if (box != null) {
                    final loc = box.globalToLocal(d.globalPosition);
                    final rel = (loc.dx / w).clamp(0.0, 1.0);
                    await _seekToProgress(rel);
                  }
                },
                child: CustomPaint(
                  painter: _WaveformPainter(
                    progress: progress,
                    waveformHeights: _waveformHeights,
                    filledColor: widget.activeAudioSliderColor,
                    unfilledColor: widget.inactiveAudioSliderColor,
                  ),
                  size: Size(w, 40),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  final double progress;
  final List<double> waveformHeights;
  final Color filledColor;
  final Color unfilledColor;

  _WaveformPainter({
    required this.progress,
    required this.waveformHeights,
    required this.filledColor,
    required this.unfilledColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const barWidth = 3.0;
    const spacing = 2.0;
    final count = waveformHeights.length;
    final totalWidth = count * barWidth + (count - 1) * spacing;
    final startX = (size.width - totalWidth) / 2;

    for (var i = 0; i < count; i++) {
      final h = waveformHeights[i];
      final x = startX + i * (barWidth + spacing);
      final paint = Paint()
        ..color = (i / count <= progress) ? filledColor : unfilledColor
        ..style = PaintingStyle.fill;

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, (size.height - h) / 2, barWidth, h),
          const Radius.circular(2),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter old) =>
      old.progress != progress ||
      old.waveformHeights != waveformHeights ||
      old.filledColor != filledColor ||
      old.unfilledColor != unfilledColor;
}
