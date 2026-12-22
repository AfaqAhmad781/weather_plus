import 'package:flutter/material.dart';

class CustomWeatherCard extends StatefulWidget {
  final Widget child;
  final double width;
  final double? height;
  final VoidCallback? onTap;

  const CustomWeatherCard({
    super.key,
    required this.child,
    required this.width,
    this.height,
    this.onTap,
  });

  @override
  State<CustomWeatherCard> createState() => _CustomWeatherCardState();
}

class _CustomWeatherCardState extends State<CustomWeatherCard> {

  bool _ispressed = false;

  void _onTapDown (TapDownDetails details) {
    setState(() {
      _ispressed = true;
    });
  }
  void _onTapUp(TapUpDetails details) {
    setState(() {
      _ispressed = false;
    });

    if (widget.onTap != null) {
      widget.onTap!();
    }
  }
  void _onTapCancel() {
    setState(() {
      _ispressed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: _ispressed ? 0.80 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: Container(
          width: widget.width,
          height: widget.height,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.15),
              width: 1,
            ),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}