import 'dart:async';

import 'package:flutter/services.dart';

import 'account_profile.dart';

class AccountStore {
  AccountStore._();

  static const _channel = MethodChannel('spark/account');
  static AccountProfile? current;

  static Future<AccountProfile?> load() async {
    try {
      final raw = await _channel
          .invokeMapMethod<Object?, Object?>('loadAccount')
          .timeout(const Duration(seconds: 2));
      if (raw == null) return current;
      current = AccountProfile.fromMap(raw);
      return current;
    } on MissingPluginException {
      return current;
    } on PlatformException {
      return current;
    } on TimeoutException {
      return current;
    }
  }

  static Future<void> save(AccountProfile account) async {
    current = account;
    try {
      await _channel
          .invokeMethod<void>('saveAccount', account.toMap())
          .timeout(const Duration(seconds: 2));
    } on MissingPluginException {
      // Widget tests and unsupported targets keep an in-memory session.
    } on PlatformException {
      // A backend session can replace this local session later.
    } on TimeoutException {
      // Never trap the user on the account screen.
    }
  }
}
