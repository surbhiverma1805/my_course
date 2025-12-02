import 'package:my_course/exports/exports.dart';

/// Extension for space
extension Space on int {
  Widget toSpace({bool horizontally = true, bool vertically = true}) {
    assert(horizontally != false || vertically != false);
    return SizedBox(
      width: horizontally ? toDouble() : 0,
      height: vertically ? toDouble() : 0,
    );
  }

  Widget get height => SizedBox(height: toDouble());

  Widget get width => SizedBox(width: toDouble());
}
