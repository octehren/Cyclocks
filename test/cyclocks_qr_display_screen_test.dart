import 'dart:math';
import 'dart:typed_data';

import 'package:cyclocks/helpers/cyclocks_backup_service.dart';
import 'package:cyclocks/presentation/screens/cyclocks_qr_display_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  testWidgets('desktop QR screen animates a complete multi-frame backup', (
    tester,
  ) async {
    final random = Random(42);
    final backup = CyclocksBackupFile(
      filename: 'backup_20260829T120000000Z.cyclocks',
      bytes: Uint8List.fromList(
        List<int>.generate(5000, (_) => random.nextInt(256)),
      ),
      cyclockCount: 12,
    );

    await tester.pumpWidget(
      MaterialApp(home: CyclocksQrDisplayScreen(backup: backup)),
    );

    expect(find.text('Cyclocks QR sync'), findsOneWidget);
    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.text('Frame 1 of 10'), findsOneWidget);
    expect(find.text(cyclocksBackupDisclaimer), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 900));
    expect(find.text('Frame 2 of 10'), findsOneWidget);

    final toggle = find.byKey(const Key('toggleCyclocksQrAnimation'));
    await tester.ensureVisible(toggle);
    await tester.tap(toggle);
    await tester.pump();
    final frozenProgress = tester
        .widget<Text>(find.byKey(const Key('cyclocksQrFrameProgress')))
        .data;
    await tester.pump(const Duration(seconds: 2));
    expect(
      tester
          .widget<Text>(find.byKey(const Key('cyclocksQrFrameProgress')))
          .data,
      frozenProgress,
    );
  });
}
