import 'package:flutter/material.dart';

import '../core/app_look.dart';

/// CyberDog design tokens: one place for the colours and glows, in two looks. The light look is
/// the default; Desert is the sepia pixel version (see [AppLook]). A token is read when a widget
/// builds, so a change of look rebuilds the app (see NightdropApp).
abstract final class CyberDog {
  static bool get desert => AppLook.desert.value;

  static Color get accent => desert ? const Color(0xFF4A766F) : const Color(0xFF1F6FFF);
  static Color get accentLight => desert ? const Color(0xFF3F6A64) : const Color(0xFF2A7BFF);
  static Color get accentDark => desert ? const Color(0xFF2F524D) : const Color(0xFF1557D8);

  /// The ink of an earned rank. (The name dates from the violet palette.)
  static Color get violetSoft => desert ? const Color(0xFF2F524D) : const Color(0xFF1557D8);
  static Color get hairline => desert ? const Color(0x664A3424) : const Color(0x3D7A9BD6);
  static Color get hairlineBright => desert ? const Color(0xFF94704F) : const Color(0x991F6FFF);
  static Color get panel => desert ? const Color(0xFFF6ECD6) : const Color(0xFFFFFFFF);
  static Color get rankInk => desert ? const Color(0xFF6E5038) : const Color(0xFF8E99AA);

  /// "Dog" in the wordmark.
  static Color get brandDog => desert ? const Color(0xFF3F6A64) : const Color(0xFF22B4F2);

  static LinearGradient get outgoing => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        // Deep enough at both ends for the white text of an outgoing message.
        colors: desert
            ? const [Color(0xFF4A766F), Color(0xFF3F6A64)]
            : const [Color(0xFF1F7BFF), Color(0xFF1A5AE8)],
      );

  /// The only glow in the chat: a faint one under the send button, slightly stronger on press.
  /// In Desert it is a hard pixel shadow instead.
  static List<BoxShadow> get glow => desert
      ? const [BoxShadow(color: Color(0xFF2B1D14), offset: Offset(3, 3))]
      : const [BoxShadow(color: Color(0x4D1F6FFF), blurRadius: 12)];
  static List<BoxShadow> get glowPressed => desert
      ? const [BoxShadow(color: Color(0xFF2B1D14), offset: Offset(1, 1))]
      : const [BoxShadow(color: Color(0x801F6FFF), blurRadius: 16)];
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
      CyberDog.desert ? 'assets/brand/logo-icon-desert.png' : 'assets/brand/logo-icon.png',
      width: size,
      height: size,
      filterQuality: CyberDog.desert ? FilterQuality.none : FilterQuality.medium,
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

  static List<List<Color>> get _set => CyberDog.desert ? _desertPalettes : _palettes;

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
        // Desert draws square: pixel art has no round corners.
        shape: CyberDog.desert ? BoxShape.rectangle : BoxShape.circle,
        borderRadius: CyberDog.desert ? BorderRadius.circular(2) : null,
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
              borderRadius: BorderRadius.circular(CyberDog.desert ? 2 : radius),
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
            shape: CyberDog.desert ? BoxShape.rectangle : BoxShape.circle,
            borderRadius: CyberDog.desert ? BorderRadius.circular(2) : null,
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
