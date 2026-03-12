String formatDuration(int seconds) {
  final int minutes = seconds ~/ 60; // integer division
  final int remainingSeconds = seconds % 60;
  final String secondsStr = remainingSeconds.toString().padLeft(2, '0');
  return '$minutes:$secondsStr';
}