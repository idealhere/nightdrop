import 'package:flutter/material.dart';

import '../core/app_look.dart';

/// The app-wide backdrop: the brand's light white-and-silver scene, washed out so that text and
/// message bubbles stay in front. One static image.
class AppBackdrop extends StatelessWidget {
  const AppBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // The other looks: each its own picture behind every screen.
    final skin = switch (AppLook.current.value) {
      // The faded pixel desert of the site, scaled up without smoothing.
      Look.desert => const BoxDecoration(
          color: Color(0xFFEBDCBC),
          image: DecorationImage(
            image: AssetImage('assets/brand/backdrop-desert.png'),
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            filterQuality: FilterQuality.none,
          ),
        ),
      // A dark tube: scan lines and a faint grid, repeated.
      Look.terminal => const BoxDecoration(
          color: Color(0xFF0B100C),
          image: DecorationImage(
            image: AssetImage('assets/brand/backdrop-terminal.png'),
            repeat: ImageRepeat.repeat,
            filterQuality: FilterQuality.none,
          ),
        ),
      // Khaki with faded camouflage.
      Look.field => const BoxDecoration(
          color: Color(0xFFCFC4A0),
          image: DecorationImage(
            image: AssetImage('assets/brand/backdrop-field.png'),
            repeat: ImageRepeat.repeat,
          ),
        ),
      // Snow, with a mountain ridge along the top.
      Look.arctic => const BoxDecoration(
          color: Color(0xFFF4F8FA),
          image: DecorationImage(
            image: AssetImage('assets/brand/backdrop-arctic.png'),
            fit: BoxFit.fitWidth,
            alignment: Alignment.topCenter,
          ),
        ),
      Look.light => null,
    };
    if (skin != null) return DecoratedBox(decoration: skin, child: child);
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Color(0xFFF6F8FC),
        image: DecorationImage(
          image: AssetImage('assets/brand/backdrop-light.jpg'),
          fit: BoxFit.cover,
          opacity: .42,
        ),
      ),
      // The detail of the scene fades towards the bottom, which is where chat lists and the
      // composer are: the lower half is nearly plain.
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0x00F6F8FC), Color(0xE6F6F8FC)],
            stops: [0.2, 0.85],
          ),
        ),
        child: child,
      ),
    );
  }
}
