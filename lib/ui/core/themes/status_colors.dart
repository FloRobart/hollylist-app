import 'package:flutter/material.dart';

/// Colors of a status: its background, and what is written on it.
@immutable
class StatusColorPair {
  const StatusColorPair({required this.background, required this.foreground});

  final Color background;
  final Color foreground;

  StatusColorPair lerp(StatusColorPair other, double ratio) {
    return StatusColorPair(
      background: Color.lerp(background, other.background, ratio)!,
      foreground: Color.lerp(foreground, other.foreground, ratio)!,
    );
  }
}

/// Colors of the statuses of the gifts, readable in the light theme and in the dark one.
/// A status is never told by its color alone: an icon and a text always come with it.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors({
    required this.missing,
    required this.toBuy,
    required this.ready,
    required this.idea,
  });

  static const StatusColors light = StatusColors(
    missing: StatusColorPair(
      background: Color(0xFFFBDDDA),
      foreground: Color(0xFF8C1D18),
    ),
    toBuy: StatusColorPair(
      background: Color(0xFFFFE9BF),
      foreground: Color(0xFF6B4300),
    ),
    ready: StatusColorPair(
      background: Color(0xFFD8F0DA),
      foreground: Color(0xFF14532D),
    ),
    idea: StatusColorPair(
      background: Color(0xFFDCE6FB),
      foreground: Color(0xFF1E3A7B),
    ),
  );

  static const StatusColors dark = StatusColors(
    missing: StatusColorPair(
      background: Color(0xFF54201C),
      foreground: Color(0xFFFFB9B2),
    ),
    toBuy: StatusColorPair(
      background: Color(0xFF47330A),
      foreground: Color(0xFFFFD58A),
    ),
    ready: StatusColorPair(
      background: Color(0xFF1D3B24),
      foreground: Color(0xFFA8E0B0),
    ),
    idea: StatusColorPair(
      background: Color(0xFF22325A),
      foreground: Color(0xFFB8CBFF),
    ),
  );

  final StatusColorPair missing;
  final StatusColorPair toBuy;
  final StatusColorPair ready;
  final StatusColorPair idea;

  /// The colors of the current theme.
  static StatusColors of(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return theme.extension<StatusColors>() ?? (isDark ? dark : light);
  }

  @override
  StatusColors copyWith({
    StatusColorPair? missing,
    StatusColorPair? toBuy,
    StatusColorPair? ready,
    StatusColorPair? idea,
  }) {
    return StatusColors(
      missing: missing ?? this.missing,
      toBuy: toBuy ?? this.toBuy,
      ready: ready ?? this.ready,
      idea: idea ?? this.idea,
    );
  }

  @override
  StatusColors lerp(StatusColors? other, double ratio) {
    if (other == null) return this;

    return StatusColors(
      missing: missing.lerp(other.missing, ratio),
      toBuy: toBuy.lerp(other.toBuy, ratio),
      ready: ready.lerp(other.ready, ratio),
      idea: idea.lerp(other.idea, ratio),
    );
  }
}
