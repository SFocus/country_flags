/// Defines the shape of the displayed flag.
enum FlagShape {
  /// Standard rectangular flag shape.
  rectangle,

  /// Circular flag shape (clipped with ClipOval).
  circle,

  /// Rounded rectangle flag shape with customizable border radius.
  roundedRectangle,
}

/// Defines the aspect ratio of the flag SVG source.
enum FlagAspectRatio {
  /// Standard rectangular flags with 4:3 aspect ratio.
  /// These are the traditional flag proportions.
  ratio4x3,

  /// Square flags with 1:1 aspect ratio.
  /// Perfect for circular displays or uniform layouts.
  ratio1x1,
}
