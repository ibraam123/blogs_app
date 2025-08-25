int calculateReadingTime(String content) {
  // Average reading speed is around 225 words per minute.
  const averageReadingSpeedWPM = 225;

  // Remove leading/trailing whitespace and split by any whitespace character.
  final words = content.trim().split(RegExp(r'\s+'));
  // Filter out empty strings that might result from multiple spaces.
  final wordCount = words.where((word) => word.isNotEmpty).length;

  final readingTime = wordCount / averageReadingSpeedWPM;

  return readingTime.ceil();
}