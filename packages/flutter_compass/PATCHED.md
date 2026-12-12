# flutter_compass 0.8.1, patched for Where Is Kenny

Copied from pub.dev (MIT, see LICENSE) so the compass accuracy is reported honestly:

- Android: accuracy comes only from the rotation-vector and magnetic-field
  sensors (the worse of the two), never the accelerometer. "Unreliable" is
  reported as 90° instead of -1, and -1 now only means "not reported yet".
- iOS: when Core Location marks the heading invalid (negative accuracy), the
  last heading is re-sent with 180° accuracy instead of sending nothing.
