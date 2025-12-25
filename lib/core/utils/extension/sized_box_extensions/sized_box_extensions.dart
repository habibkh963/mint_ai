// ------------------------------------------------------------
// SizedBox Extensions
// ------------------------------------------------------------

import 'package:flutter/material.dart';

/// Creates a vertical space using SizedBox with given height.
/// Example: `20.h`
extension SizedBoxX on num {
  /// Returns a SizedBox with height = this number.
  SizedBox get kh => SizedBox(height: toDouble());

  /// Returns a SizedBox with width = this number.
  SizedBox get kw => SizedBox(width: toDouble());

  /// Returns a SizedBox with both width and height = this number.
  SizedBox get ks => SizedBox(width: toDouble(), height: toDouble());
}
