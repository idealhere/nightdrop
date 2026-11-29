import 'package:flutter/material.dart';

import 'cyberdog.dart';

/// The CyberDog wordmark: mixed case, with "Dog" in the light cyan of the logo.
class BrandTitle extends StatelessWidget {
  const BrandTitle({super.key, this.fontSize = 20});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Text.rich(
      TextSpan(
        text: 'Cyber',
        children: [
          TextSpan(text: 'Dog', style: TextStyle(color: CyberDog.brandDog)),
        ],
      ),
      style: TextStyle(
        // The pixel face in Desert, a size smaller: it is wide.
        fontFamily: CyberDog.desert ? 'Pixel' : null,
        fontFamilyFallback: CyberDog.desert ? const ['PixelCyrillic'] : null,
        fontSize: CyberDog.desert ? fontSize * .72 : fontSize,
        fontWeight: FontWeight.w700,
        letterSpacing: .2,
        color: scheme.onSurface,
      ),
    );
  }
}
