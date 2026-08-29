import 'package:flutter/foundation.dart';

enum CyclocksQrRole { display, scan, unavailable }

CyclocksQrRole cyclocksQrRoleFor({TargetPlatform? platform, bool? isWeb}) {
  if (isWeb ?? kIsWeb) return CyclocksQrRole.display;

  return switch (platform ?? defaultTargetPlatform) {
    TargetPlatform.android || TargetPlatform.iOS => CyclocksQrRole.scan,
    TargetPlatform.linux ||
    TargetPlatform.macOS ||
    TargetPlatform.windows => CyclocksQrRole.display,
    TargetPlatform.fuchsia => CyclocksQrRole.unavailable,
  };
}
