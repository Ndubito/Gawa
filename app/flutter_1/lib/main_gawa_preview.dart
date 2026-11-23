import 'package:flutter/material.dart';
import 'package:flutter_1/gawa_ui/app.dart';

// Dev-only entry point for the Gawa UI preview (lib/gawa_ui): the redesigned
// Home, Bills and Group screens with fixed demo data. It skips Firebase and
// sign-in, and is not reachable from the real app.
//
// Run with: flutter run -t lib/main_gawa_preview.dart
void main() => runApp(const GawaApp());
