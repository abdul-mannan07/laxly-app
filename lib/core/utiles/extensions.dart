extension ImagePathExtensions on String {
  /// Converts the string to a PNG image path.
 String get toPng => 'assets/icons/$this.png';
  String get toJpg => 'assets/images/$this.jpg';
}