import 'package:flutter/material.dart';
import 'package:hbsalon/presentation/ui/size/hb_rounds.dart';

class DefaultDialog extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets margin;

  const DefaultDialog({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
    this.margin = const EdgeInsets.all(20.0),
  });

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    const double dialogMaxW = 300;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: HbRounds.borderRadiusL),
      child: Container(
        width: screenW<300 ? double.infinity : dialogMaxW,
        padding: padding,
        child: child,
      ),
    );
  }
}
