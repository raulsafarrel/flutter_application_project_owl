import 'package:flutter/material.dart';

// Helper untuk mengubah Color ke Hex string untuk SVG
extension ColorToHex on Color {
  String toHex() => '#${value.toRadixString(16).substring(2, 8)}';
}
