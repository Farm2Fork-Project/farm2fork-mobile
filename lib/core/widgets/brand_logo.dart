import 'package:flutter/material.dart';
import 'package:farm2fork_mobile/core/localization/l10n_extension.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/brand/mark.png',
      width: size,
      height: size,
      excludeFromSemantics: true,
    );
  }
}

class BrandWordmark extends StatelessWidget {
  const BrandWordmark({super.key, this.width = 192});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/brand/wordmark.png',
      width: width,
      fit: BoxFit.contain,
      semanticLabel: context.l10n.appName,
    );
  }
}
