import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../core/app_theme.dart';
import '../services/audio_service.dart';

class AudioPlayerWidget extends StatefulWidget {
  final int? surah;
  final int? ayah;
  final String duaText;

  const AudioPlayerWidget({
    super.key,
    required this.surah,
    required this.ayah,
    required this.duaText,
  });

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  bool _isPlaying = false;
  bool _isLoading = false;
  final AudioPlayer _player = AudioService().player;

  @override
  void initState() {
    super.initState();
    _player.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
          if (state == PlayerState.stopped || state == PlayerState.completed) {
            _isLoading = false;
          }
        });
      }
    });
  }

  Future<void> _togglePlay() async {
    try {
      if (_isPlaying) {
        await _player.pause();
        return;
      }

      setState(() {
        _isLoading = true;
      });

      if (widget.surah != null && widget.ayah != null) {
        final url = await AudioService().getAyahAudioUrl(widget.surah!, widget.ayah!);
        if (url != null) {
          await _player.play(UrlSource(url));
          setState(() {
            _isLoading = false;
          });
          return;
        }
      }

      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('التلاوة الصوتية متوفرة للأدعية المرفقة بآيات قرآنية محددة'),
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (_) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.surah == null || widget.ayah == null) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.accentColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(
          color: AppTheme.accentColor.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: _isLoading ? null : _togglePlay,
            icon: _isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    _isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded,
                    color: AppTheme.accentColor,
                    size: 36,
                  ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'استماع للتلاوة الصوتية',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: AppTheme.primaryColor,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'تلاوة الآية الكريمة بصوت القارئ',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
