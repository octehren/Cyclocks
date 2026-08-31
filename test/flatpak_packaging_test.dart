import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  const appId = 'io.github.octehren.Cyclocks';

  test('Flatpak manifest pins build inputs and least-privilege access', () {
    final manifest = File('$appId.yml').readAsStringSync();

    expect(manifest, contains('id: $appId'));
    expect(manifest, contains("runtime-version: '25.08'"));
    expect(manifest, contains('command: cyclocks'));
    expect(manifest, contains('--socket=pulseaudio'));
    expect(manifest, contains('--persist=Documents'));
    expect(manifest, contains('--talk-name=org.freedesktop.Notifications'));
    expect(manifest, contains('--talk-name=org.freedesktop.ScreenSaver'));
    expect(manifest, isNot(contains('--share=network')));
    expect(manifest, isNot(contains('--filesystem=home')));
    expect(manifest, isNot(contains('--filesystem=host')));
    expect(
      manifest,
      contains('commit: 2d71442045edf9fa4994f3befc7932174aaf0514'),
    );
    expect(manifest, contains('generated/modules/flutter-sdk-3.44.1.json'));
    expect(manifest, contains('generated/sources/pubspec.json'));
  });

  test('Flatpak exports matching desktop and AppStream identities', () {
    final desktop = File('$appId.desktop').readAsStringSync();
    final metainfo = File('$appId.metainfo.xml').readAsStringSync();

    expect(desktop, contains('Name=Cyclocks'));
    expect(desktop, contains('Exec=cyclocks'));
    expect(desktop, contains('Icon=$appId'));
    expect(metainfo, contains('<id>$appId</id>'));
    expect(
      metainfo,
      contains('<launchable type="desktop-id">$appId.desktop</launchable>'),
    );
    expect(metainfo, contains('<binary>cyclocks</binary>'));
    expect(metainfo, contains('<project_license>MIT</project_license>'));
    expect(metainfo, contains('<release version="1.0.0"'));
    expect(
      metainfo,
      contains(
        'https://raw.githubusercontent.com/octehren/Cyclocks/master/'
        'screenshots/cyclocks-library.png',
      ),
    );
    expect(File('screenshots/cyclocks-library.png').existsSync(), isTrue);
  });

  test('Flatpak offline dependency inputs are generated', () {
    expect(File('generated/sources/pubspec.json').existsSync(), isTrue);
    expect(
      File('generated/modules/flutter-sdk-3.44.1.json').existsSync(),
      isTrue,
    );
    expect(
      File('generated/patches/flutter/shared.sh.patch').existsSync(),
      isTrue,
    );
    expect(
      File('flatpak/io.github.octehren.Cyclocks-linux-id.patch').existsSync(),
      isTrue,
    );
  });

  test('project license and third-party sound credits are documented', () {
    final license = File('LICENSE').readAsStringSync();
    final readme = File('README.md').readAsStringSync();

    expect(license, startsWith('MIT License'));
    expect(license, contains('Copyright (c) 2026 Sassy Software'));
    expect(
      readme,
      contains(
        'The sounds below or their modifications helped to make the app.',
      ),
    );
    for (final soundId in <String>[
      '104183',
      '201159',
      '843046',
      '554655',
      '592873',
      '636113',
      '638530',
      '35291',
      '173932',
      '611113',
      '607244',
      '523654',
      '60013',
      '619709',
      '731476',
      '45650',
    ]) {
      expect(readme, contains('https://freesound.org/s/$soundId/'));
    }
  });
}
