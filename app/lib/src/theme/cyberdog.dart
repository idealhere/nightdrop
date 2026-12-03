import 'package:flutter/material.dart';

import '../core/app_look.dart';

/// The colours of one look.
class _Tokens {
  const _Tokens({
    required this.accent,
    required this.accentLight,
    required this.accentDark,
    required this.violetSoft,
    required this.hairline,
    required this.hairlineBright,
    required this.panel,
    required this.rankInk,
    required this.brandDog,
    required this.outgoing,
    required this.glow,
    required this.glowPressed,
  });

  final Color accent, accentLight, accentDark, violetSoft, hairline, hairlineBright, panel, rankInk, brandDog;
  final List<Color> outgoing;
  final List<BoxShadow> glow, glowPressed;
}

/// CyberDog design tokens: one place for the colours and glows, for each look (see [AppLook]).
/// A token is read when a widget builds, so a change of look rebuilds the app (see NightdropApp).
abstract final class CyberDog {
  static Look get look => AppLook.current.value;
  static bool get desert => look == Look.desert;

  /// Every look but the light one draws square corners.
  static bool get square => look != Look.light;

  static const _hardShadow = [BoxShadow(color: Color(0xFF2B1D14), offset: Offset(3, 3))];
  static const _hardPressed = [BoxShadow(color: Color(0xFF2B1D14), offset: Offset(1, 1))];

  static const _looks = <Look, _Tokens>{
    Look.light: _Tokens(
      accent: Color(0xFF1F6FFF), accentLight: Color(0xFF2A7BFF), accentDark: Color(0xFF1557D8),
      violetSoft: Color(0xFF1557D8), hairline: Color(0x3D7A9BD6), hairlineBright: Color(0x991F6FFF),
      panel: Color(0xFFFFFFFF), rankInk: Color(0xFF8E99AA), brandDog: Color(0xFF22B4F2),
      outgoing: [Color(0xFF1F7BFF), Color(0xFF1A5AE8)],
      glow: [BoxShadow(color: Color(0x4D1F6FFF), blurRadius: 12)],
      glowPressed: [BoxShadow(color: Color(0x801F6FFF), blurRadius: 16)],
    ),
    Look.desert: _Tokens(
      accent: Color(0xFF4A766F), accentLight: Color(0xFF3F6A64), accentDark: Color(0xFF2F524D),
      violetSoft: Color(0xFF2F524D), hairline: Color(0x664A3424), hairlineBright: Color(0xFF94704F),
      panel: Color(0xFFF6ECD6), rankInk: Color(0xFF6E5038), brandDog: Color(0xFF3F6A64),
      outgoing: [Color(0xFF4A766F), Color(0xFF3F6A64)],
      glow: _hardShadow, glowPressed: _hardPressed,
    ),
    Look.terminal: _Tokens(
      accent: Color(0xFF2F7A45), accentLight: Color(0xFF58D978), accentDark: Color(0xFF245F36),
      violetSoft: Color(0xFF8CF0A2), hairline: Color(0x803A6B45), hairlineBright: Color(0xFF58D978),
      panel: Color(0xFF101811), rankInk: Color(0xFF7CB487), brandDog: Color(0xFF58D978),
      outgoing: [Color(0xFF2F7A45), Color(0xFF276B3B)],
      glow: [BoxShadow(color: Color(0x6658D978), blurRadius: 10)],
      glowPressed: [BoxShadow(color: Color(0x9958D978), blurRadius: 14)],
    ),
    Look.field: _Tokens(
      accent: Color(0xFFB8541A), accentLight: Color(0xFF4B5320), accentDark: Color(0xFF8C3F12),
      violetSoft: Color(0xFF4B5320), hairline: Color(0x401F2316), hairlineBright: Color(0xFF4B5320),
      panel: Color(0xFFE6DDBD), rankInk: Color(0xFF5A5E40), brandDog: Color(0xFFB8541A),
      outgoing: [Color(0xFFB8541A), Color(0xFFA04812)],
      glow: [BoxShadow(color: Color(0xFF1F2316), offset: Offset(3, 3))],
      glowPressed: [BoxShadow(color: Color(0xFF1F2316), offset: Offset(1, 1))],
    ),
    Look.arctic: _Tokens(
      accent: Color(0xFFC8352A), accentLight: Color(0xFF2C5A4C), accentDark: Color(0xFF9E2A21),
      violetSoft: Color(0xFF2C5A4C), hairline: Color(0xFFD7E4EA), hairlineBright: Color(0xFFC8352A),
      panel: Color(0xFFFFFFFF), rankInk: Color(0xFF5B7068), brandDog: Color(0xFFC8352A),
      outgoing: [Color(0xFFC8352A), Color(0xFFB02E25)],
      glow: [BoxShadow(color: Color(0x33173129), blurRadius: 10, offset: Offset(0, 3))],
      glowPressed: [BoxShadow(color: Color(0x55173129), blurRadius: 12, offset: Offset(0, 2))],
    ),
  };

  static _Tokens get _t => _looks[look]!;

  static Color get accent => _t.accent;
  static Color get accentLight => _t.accentLight;
  static Color get accentDark => _t.accentDark;

  /// The ink of an earned rank. (The name dates from the violet palette.)
  static Color get violetSoft => _t.violetSoft;
  static Color get hairline => _t.hairline;
  static Color get hairlineBright => _t.hairlineBright;
  static Color get panel => _t.panel;
  static Color get rankInk => _t.rankInk;

  /// "Dog" in the wordmark.
  static Color get brandDog => _t.brandDog;

  /// Deep enough at both ends for the white text of an outgoing message.
  static LinearGradient get outgoing => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: _t.outgoing,
      );

  /// The glow under the send button, slightly stronger on press; a hard shadow where the look is
  /// drawn rather than lit.
  static List<BoxShadow> get glow => _t.glow;
  static List<BoxShadow> get glowPressed => _t.glowPressed;

  /// The logo picture for the look, and whether it is pixel art (drawn without smoothing).
  static String get logoAsset => switch (look) {
        Look.desert => 'assets/brand/logo-icon-desert.png',
        Look.terminal => 'assets/brand/logo-icon-terminal.png',
        Look.field => 'assets/brand/logo-icon-field.png',
        _ => 'assets/brand/logo-icon.png',
      };
  static bool get pixelArt => look == Look.desert || look == Look.terminal;
}

/// The CyberDog mark: an angular dog's head facing right, drawn as a few vector strokes so it stays
/// sharp from 16 px up and costs no image asset. The muzzle doubles as a "send" arrow.
class CyberDogMark extends StatelessWidget {
  const CyberDogMark({super.key, this.size = 24, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _MarkPainter(color ?? Theme.of(context).colorScheme.secondary),
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter(this.color);

  final Color color;

  // The same shapes as logo-mark.svg, on a 24-unit grid: the profile, the front ear, the nose,
  // the throat and the eye. Traced from the brand artwork.
  static const _strokes = <List<Offset>>[
    [
      Offset(1.96, 18.25), Offset(2.32, 16.09), Offset(6.65, 8.53), Offset(7.19, 9.16), Offset(7.55, 6.73), Offset(10.43, 2.23), Offset(10.79, 7.36), Offset(13.04, 7.54), Offset(14.66, 8.08), Offset(15.56, 8.71), Offset(16.01, 10.15), Offset(19.7, 11.68), Offset(22.04, 12.22), Offset(20.69, 13.39), Offset(18.89, 15.38), Offset(12.77, 16.63), Offset(12.5, 17.0),
    ],
    [
      Offset(11.69, 7.27), Offset(13.85, 2.95), Offset(14.66, 8.08),
    ],
    [
      Offset(19.7, 11.68), Offset(19.79, 12.49), Offset(20.69, 13.39),
    ],
    [
      Offset(12.13, 17.54), Offset(11.23, 20.86), Offset(11.69, 21.77),
    ],
  ];
  static const _eye = <Offset>[Offset(12.22, 10.33), Offset(13.31, 10.02), Offset(14.38, 10.43), Offset(13.31, 10.83)];

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.shortestSide / 24;
    final lines = Path();
    for (final stroke in _strokes) {
      lines.moveTo(stroke.first.dx * k, stroke.first.dy * k);
      for (final p in stroke.skip(1)) {
        lines.lineTo(p.dx * k, p.dy * k);
      }
    }
    canvas.drawPath(
      lines,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        // A little heavier at small sizes, so the mark still reads at 16-24 px.
        ..strokeWidth = (size.shortestSide < 20 ? 1.6 : 1.1) * k
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final eye = Path()..moveTo(_eye.first.dx * k, _eye.first.dy * k);
    for (final p in _eye.skip(1)) {
      eye.lineTo(p.dx * k, p.dy * k);
    }
    canvas.drawPath(eye..close(), Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _MarkPainter oldDelegate) => oldDelegate.color != color;
}

/// The CyberDog logo: the brand's dog head, as a picture. Falls back to the drawn mark if the
/// image cannot be loaded.
class CyberDogLogo extends StatelessWidget {
  const CyberDogLogo({super.key, this.size = 32});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      CyberDog.logoAsset,
      width: size,
      height: size,
      filterQuality: CyberDog.pixelArt ? FilterQuality.none : FilterQuality.medium,
      errorBuilder: (_, __, ___) => CyberDogMark(size: size),
    );
  }
}

/// A round avatar for a person or a group: the CyberDog head — or the group sign — on a soft
/// gradient. The colour is picked from the chat's id, so each chat keeps its own, or given
/// outright by [palette] (one's own avatar, chosen in the profile).
class CyberDogAvatar extends StatelessWidget {
  const CyberDogAvatar({
    super.key,
    required this.seed,
    required this.label,
    this.group = false,
    this.radius = 26,
    this.palette,
  });

  /// One of [paletteCount] colours, instead of the one picked from [seed].
  final int? palette;

  static int get paletteCount => _palettes.length;

  static const _desertPalettes = <List<Color>>[
    [Color(0xFF94704F), Color(0xFF6E5038)],
    [Color(0xFF5F8A84), Color(0xFF3F6A64)],
    [Color(0xFFB8966C), Color(0xFF94704F)],
    [Color(0xFF6E5038), Color(0xFF4A3424)],
    [Color(0xFF9C4A2E), Color(0xFF6E3420)],
    [Color(0xFFD6BD94), Color(0xFFB8966C)],
    [Color(0xFF4A766F), Color(0xFF2F524D)],
    [Color(0xFF4A3424), Color(0xFF2B1D14)],
  ];

  static const _terminalPalettes = <List<Color>>[
    [Color(0xFF2F7A45), Color(0xFF1C4A2A)],
    [Color(0xFF3E8F57), Color(0xFF245F36)],
    [Color(0xFF4FA866), Color(0xFF2F6B3F)],
    [Color(0xFF26543A), Color(0xFF15301F)],
    [Color(0xFF5BB56F), Color(0xFF2F7A45)],
    [Color(0xFF356B4A), Color(0xFF1F3F2C)],
    [Color(0xFF46A05E), Color(0xFF276B3B)],
    [Color(0xFF2B6140), Color(0xFF173522)],
  ];

  static const _fieldPalettes = <List<Color>>[
    [Color(0xFF4B5320), Color(0xFF33391A)],
    [Color(0xFF7A7046), Color(0xFF5A532F)],
    [Color(0xFFB8541A), Color(0xFF8C3F12)],
    [Color(0xFF5E6A2E), Color(0xFF3F4720)],
    [Color(0xFF8A7D4F), Color(0xFF665C37)],
    [Color(0xFF3B4028), Color(0xFF262A18)],
    [Color(0xFFA0602A), Color(0xFF7A471C)],
    [Color(0xFF6B7340), Color(0xFF4B5320)],
  ];

  static const _arcticPalettes = <List<Color>>[
    [Color(0xFF2C5A4C), Color(0xFF1C3F35)],
    [Color(0xFF4F7D92), Color(0xFF345A6B)],
    [Color(0xFFC8352A), Color(0xFF9E2A21)],
    [Color(0xFF3D6E62), Color(0xFF275247)],
    [Color(0xFF6C8C99), Color(0xFF4A6874)],
    [Color(0xFF1F4A3E), Color(0xFF13302A)],
    [Color(0xFF7FA3B3), Color(0xFF557B8C)],
    [Color(0xFF8E3A33), Color(0xFF6B2A25)],
  ];

  static List<List<Color>> get _set => switch (CyberDog.look) {
        Look.light => _palettes,
        Look.desert => _desertPalettes,
        Look.terminal => _terminalPalettes,
        Look.field => _fieldPalettes,
        Look.arctic => _arcticPalettes,
      };

  /// What the colour is picked from: stays the same for the same chat.
  final String seed;

  /// The name; its first letter is shown.
  final String label;
  final bool group;
  final double radius;

  static const _palettes = <List<Color>>[
    [Color(0xFF7A5CFF), Color(0xFF2B2A6B)],
    [Color(0xFF6FB6FF), Color(0xFF1F6FFF)],
    [Color(0xFFFF8FB8), Color(0xFF8A6BD1)],
    [Color(0xFF3F7BD6), Color(0xFF0B1630)],
    [Color(0xFF5AD1C0), Color(0xFF2C8E86)],
    [Color(0xFF8FA3BF), Color(0xFF51627A)],
    [Color(0xFF6BC48A), Color(0xFF1D5A3A)],
    [Color(0xFF2AA8FF), Color(0xFF5A5CFF)],
  ];

  /// The gradient for [seed]: a plain sum of its characters, so it does not change between runs.
  static List<Color> paletteFor(String seed) {
    var sum = 0;
    for (final unit in seed.codeUnits) {
      sum = (sum + unit) & 0x7fffffff;
    }
    return _set[sum % _set.length];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: radius * 2,
      height: radius * 2,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        // Every look but the light one draws square.
        shape: CyberDog.square ? BoxShape.rectangle : BoxShape.circle,
        borderRadius: CyberDog.square ? BorderRadius.circular(2) : null,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: palette != null ? _set[palette! % _set.length] : paletteFor(seed),
        ),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: const [BoxShadow(color: Color(0x2E1C3E78), blurRadius: 8, offset: Offset(0, 3))],
      ),
      child: group
          ? Icon(Icons.groups_rounded, color: Colors.white, size: radius)
          : ClipRRect(
              borderRadius: BorderRadius.circular(CyberDog.square ? 2 : radius),
              child: Padding(
                padding: EdgeInsets.only(top: radius * .16),
                child: CyberDogLogo(size: radius * 1.62),
              ),
            ),
    );
  }
}

/// A user's rank inside CyberDog, shown as a small, deliberately quiet badge. CyberDog is the
/// app; a rank such as NightDog is a status within it. The rank arrives as an id so new ranks can
/// be added to [_labels] without touching the screens that show the badge.
class UserRankBadge extends StatelessWidget {
  const UserRankBadge({super.key, required this.rank});

  /// The rank every user has until more ranks exist.
  static const defaultRank = 'nightdog';

  static const _labels = {'nightdog': 'NightDog', 'cyberdog': 'CyberDog'};

  /// Ranks that have been earned are drawn in the brand blue; the starting rank stays muted.
  static const _earned = {'cyberdog'};

  final String rank;

  @override
  Widget build(BuildContext context) {
    final ink = _earned.contains(rank) ? CyberDog.violetSoft : CyberDog.rankInk;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: ink.withValues(alpha: .3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CyberDogMark(size: 9, color: ink),
          const SizedBox(width: 3),
          Text(
            _labels[rank] ?? rank,
            style: TextStyle(
              fontSize: 9,
              height: 1.2,
              letterSpacing: .3,
              fontWeight: FontWeight.w600,
              color: ink,
            ),
          ),
        ],
      ),
    );
  }
}

/// The send button: a round blue button with an arrow. On press the arrow nudges up and the glow
/// strengthens slightly.
class CyberDogSendButton extends StatefulWidget {
  const CyberDogSendButton({super.key, required this.onPressed, this.semanticLabel});

  final VoidCallback onPressed;
  final String? semanticLabel;

  @override
  State<CyberDogSendButton> createState() => _CyberDogSendButtonState();
}

class _CyberDogSendButtonState extends State<CyberDogSendButton> {
  bool _down = false;

  void _set(bool down) {
    if (mounted && _down != down) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _set(true),
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: CyberDog.outgoing,
            shape: CyberDog.square ? BoxShape.rectangle : BoxShape.circle,
            borderRadius: CyberDog.square ? BorderRadius.circular(2) : null,
            boxShadow: _down ? CyberDog.glowPressed : CyberDog.glow,
          ),
          alignment: Alignment.center,
          child: AnimatedSlide(
            duration: const Duration(milliseconds: 120),
            offset: _down ? const Offset(0, -.1) : Offset.zero,
            child: const Icon(Icons.arrow_upward_rounded, size: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
