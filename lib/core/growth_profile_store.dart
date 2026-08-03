import 'dart:async';

import 'package:flutter/services.dart';

import 'growth_profile.dart';

class GrowthProfileStore {
  GrowthProfileStore._();

  static const _channel = MethodChannel('spark/growth_profile');
  static GrowthProfile? current;

  static Future<GrowthProfile?> load() async {
    try {
      final raw = await _channel
          .invokeMapMethod<Object?, Object?>('loadProfile')
          .timeout(const Duration(seconds: 2));
      if (raw == null) return current;
      current = GrowthProfile.fromMap(raw);
      return current;
    } on MissingPluginException {
      return current;
    } on PlatformException {
      return current;
    } on TimeoutException {
      return current;
    }
  }

  static Future<void> save(GrowthProfile profile) async {
    current = profile;
    try {
      await _channel
          .invokeMethod<void>('saveProfile', profile.toMap())
          .timeout(const Duration(seconds: 2));
    } on MissingPluginException {
      // Widget tests and unsupported desktop targets keep an in-memory profile.
    } on PlatformException {
      // The onboarding flow can still continue if native persistence is
      // temporarily unavailable. A later backend can retry synchronization.
    } on TimeoutException {
      // Never block the user on the welcome screen if native storage stalls.
    }
  }
}
