import 'package:flutter/material.dart';

class HbResponsiveButton extends StatefulWidget {
  final VoidCallback onTap;
  final String btnText;
  final TextStyle btnTextStyle;
  final double btnSize;
  final BorderRadius? borderRadius;
  final LinearGradient? gradient;
  final Color? color;

  const HbResponsiveButton({
    required this.onTap,
    required this.btnText,
    required this.btnTextStyle,
    required this.btnSize,
    this.borderRadius = const BorderRadius.all(Radius.circular(24.0)),
    this.color,
    this.gradient,
    super.key,
  });

  @override
  State<HbResponsiveButton> createState() => _HbResponsiveButtonState();
}

class _HbResponsiveButtonState extends State<HbResponsiveButton> {
  bool _active = false;

  void onBound() {}

  void outBound() {}

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        setState(() => _active = true);
      },
      onTapUp: (details) {
        setState(() => _active = false);
      },
      onTapCancel: () {
        setState(() => _active = false);
      },
      onTap: widget.onTap,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: widget.gradient ?? widget.gradient,
              color: widget.color ?? widget.color,
              borderRadius: widget.borderRadius,
            ),
            width: double.infinity,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: widget.btnSize),
              child: Text(
                widget.btnText,
                textAlign: TextAlign.center,
                style: widget.btnTextStyle,
              ),
            ),
          ),
          if (_active)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  borderRadius: widget.borderRadius,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
