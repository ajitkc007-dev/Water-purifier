import 'package:flutter/material.dart';

/// Centres content and caps its width so tablet/web layouts do not stretch.
class ContentBox extends StatelessWidget {
  const ContentBox({super.key, required this.child, this.maxWidth = 720});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}
