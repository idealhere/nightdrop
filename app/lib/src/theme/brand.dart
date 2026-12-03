import 'package:flutter/material.dart';

import '../core/app_look.dart';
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
        // Each look's title face; the pixel one a size smaller, it is wide.
        fontFamily: switch (CyberDog.look) {
          Look.desert => 'Pixel',
          Look.terminal => 'PlexMono',
          Look.field => 'Oswald',
          Look.arctic => 'Manrope',
          Look.light => null,
        },
        fontFamilyFallback: switch (CyberDog.look) {
          Look.desert => const ['PixelCyrillic'],
          Look.terminal => const ['PlexMonoCyrillic'],
          Look.field => const ['OswaldCyrillic'],
          Look.arctic => const ['ManropeCyrillic'],
          Look.light => null,
        },
        fontSize: CyberDog.desert ? fontSize * .72 : fontSize,
        fontWeight: FontWeight.w700,
        letterSpacing: .2,
        color: scheme.onSurface,
      ),
    );
  }
}
