import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the current time. The tests replace it, to go through time without waiting.
final clockProvider = Provider<DateTime Function()>((_) => DateTime.now);
