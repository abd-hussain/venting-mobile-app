import 'dart:io';

import 'package:flutter/material.dart';
import 'package:preferences/preferences.dart';
import 'package:venting_mobile_app/config/app_config.dart';
import 'package:venting_mobile_app/di/di_container.dart';
import 'package:venting_mobile_app/utils/api_asset_url.dart';

/// Server files that need the user's token (ID photos).
const _privateApiPathPrefix = '/v1/';

ImageProvider<Object>? registrationImageProvider(String? path) {
  if (path == null || path.trim().isEmpty) return null;

  final trimmed = path.trim();
  if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
    return NetworkImage(trimmed);
  }

  if (trimmed.startsWith(_privateApiPathPrefix)) {
    final token = diContainer<VentingPreferences>().getValue(
      SavedConstants.accessToken,
      '',
    );
    // The token only ever goes to our own API origin.
    return NetworkImage(
      resolveApiAssetUrl(trimmed, baseUrl: diContainer<AppConfig>().baseUrl),
      headers: {'Authorization': 'Bearer $token'},
    );
  }

  return FileImage(File(trimmed));
}

bool registrationPathIsRemote(String? path) {
  if (path == null) return false;
  final trimmed = path.trim().toLowerCase();
  return trimmed.startsWith('http://') ||
      trimmed.startsWith('https://') ||
      trimmed.startsWith(_privateApiPathPrefix);
}
