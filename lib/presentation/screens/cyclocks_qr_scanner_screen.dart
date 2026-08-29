import 'dart:async';
import 'dart:typed_data';

import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/cyclocks_backup_service.dart';
import 'package:cyclocks/helpers/cyclocks_qr_transfer.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class CyclocksQrScannerScreen extends StatefulWidget {
  const CyclocksQrScannerScreen({super.key, required this.database});

  final AppDatabase database;

  @override
  State<CyclocksQrScannerScreen> createState() =>
      _CyclocksQrScannerScreenState();
}

class _CyclocksQrScannerScreenState extends State<CyclocksQrScannerScreen> {
  late final MobileScannerController _scannerController;
  late final CyclocksBackupService _backupService;
  final _assembler = CyclocksQrAssembler();
  var _received = 0;
  var _total = 0;
  var _isImporting = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _backupService = CyclocksBackupService(widget.database);
    _scannerController = MobileScannerController(
      detectionSpeed: DetectionSpeed.noDuplicates,
      formats: const [BarcodeFormat.qrCode],
      autoZoom: true,
    );
  }

  @override
  void dispose() {
    unawaited(_scannerController.dispose());
    super.dispose();
  }

  void _handleCapture(BarcodeCapture capture) {
    if (_isImporting) return;

    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value == null) continue;
      try {
        final update = _assembler.addFrame(value);
        if (update.status == CyclocksQrFrameStatus.ignored) continue;
        if (mounted) {
          setState(() {
            _received = update.received;
            _total = update.total;
            _errorMessage = null;
          });
        }
        if (update.isComplete) {
          unawaited(_importBackup(update.bytes!));
          return;
        }
      } on CyclocksQrFormatException catch (error) {
        _assembler.reset();
        if (mounted) {
          setState(() {
            _received = 0;
            _total = 0;
            _errorMessage = error.message;
          });
        }
      }
    }
  }

  Future<void> _importBackup(Uint8List bytes) async {
    if (_isImporting) return;
    setState(() => _isImporting = true);
    try {
      await _scannerController.stop();
      final result = await _backupService.importBackup(bytes);
      if (!mounted) return;
      Navigator.pop(context, result);
    } catch (error) {
      if (!mounted) return;
      _assembler.reset();
      setState(() {
        _isImporting = false;
        _received = 0;
        _total = 0;
        _errorMessage = 'Could not import Cyclock data: $error';
      });
      try {
        await _scannerController.start();
      } on MobileScannerException {
        // The scanner error widget reports camera startup failures.
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = _total == 0 ? null : _received / _total;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Cyclocks QR'),
        actions: [
          IconButton(
            tooltip: 'Toggle flashlight',
            onPressed: _isImporting
                ? null
                : () => unawaited(_scannerController.toggleTorch()),
            icon: const Icon(Icons.flashlight_on_outlined),
          ),
          IconButton(
            tooltip: 'Switch camera',
            onPressed: _isImporting
                ? null
                : () => unawaited(_scannerController.switchCamera()),
            icon: const Icon(Icons.cameraswitch_outlined),
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _scannerController,
            onDetect: _handleCapture,
            errorBuilder: (context, error) => ColoredBox(
              color: Theme.of(context).colorScheme.surface,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    'Cyclocks could not open the camera. Allow camera access '
                    'in system settings and try again.\n\n${error.errorCode}',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
          IgnorePointer(
            child: Center(
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 3),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              minimum: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_isImporting) ...[
                        const LinearProgressIndicator(),
                        const SizedBox(height: 12),
                        const Text('Importing Cyclocks…'),
                      ] else ...[
                        LinearProgressIndicator(value: progress),
                        const SizedBox(height: 12),
                        Text(
                          _total == 0
                              ? 'Point the camera at a Cyclocks QR code.'
                              : 'Scanned $_received of $_total QR frames. '
                                    'Keep the camera pointed at the screen.',
                          key: const Key('cyclocksQrScanProgress'),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      if (_errorMessage != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _errorMessage!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
