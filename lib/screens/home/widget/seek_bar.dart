import 'package:flutter/material.dart';

class SeekBar extends StatefulWidget {
  final Duration duration;
  final Duration position;
  final Duration bufferedPosition;
  final void Function(Duration)? onChangeEnd;
  final bool isPlaying;

  const SeekBar({
    Key? key,
    required this.duration,
    required this.position,
    required this.bufferedPosition,
    this.onChangeEnd,
    this.isPlaying = false,
  }) : super(key: key);

  @override
  SeekBarState createState() => SeekBarState();
}

class SeekBarState extends State<SeekBar> {
  double? _dragValue;
  bool _dragging = false;

  @override
  void didUpdateWidget(covariant SeekBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.position != oldWidget.position) {
      _dragValue = null; // Reset drag value when position changes
    }
  }

  @override
  Widget build(BuildContext context) {
    final value = _dragValue ?? widget.position.inMilliseconds.toDouble();
    final max = widget.duration.inMilliseconds.toDouble();

    return Stack(
      alignment: Alignment.center,
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 2.0,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5.0),
            overlayShape: SliderComponentShape.noOverlay,
          ),
          child: Slider(
            min: 0.0,
            max: max > 0 ? max : 1.0, // Ensure max is not zero
            value: max > 0 ? value : 0.0, // Ensure value is zero if max is zero
            onChanged: (value) {
              setState(() {
                _dragValue = value;
                _dragging = true;
              });
            },
            onChangeStart: (value) {
              setState(() {
                _dragging = true;
              });
            },
            onChangeEnd: (value) {
              setState(() {
                _dragging = false;
                _dragValue = null;
              });
              widget.onChangeEnd?.call(Duration(milliseconds: value.round()));
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            left: 5.0,
            right: 16.0,
            top: 25.0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatDuration(widget.position),
                style: const TextStyle(fontSize: 12),
              ),
              Text(
                _formatDuration(widget.duration),
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}
