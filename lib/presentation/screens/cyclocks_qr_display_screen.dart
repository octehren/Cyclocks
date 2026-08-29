import 'dart:async';
import 'dart:math' as math;

import 'package:cyclocks/helpers/cyclocks_backup_service.dart';
import 'package:cyclocks/helpers/cyclocks_qr_transfer.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class CyclocksQrDisplayScreen extends StatefulWidget {
  const CyclocksQrDisplayScreen({super.key, required this.backup});

  final CyclocksBackupFile backup;

  @override
  State<CyclocksQrDisplayScreen> createState() =>
      _CyclocksQrDisplayScreenState();
}

class _CyclocksQrDisplayScreenState extends State<CyclocksQrDisplayScreen> {
  late final CyclocksQrTransfer _transfer;
  Timer? _animationTimer;
  var _frameIndex = 0;
  var _isPlaying = true;

  @override
  void initState() {
    super.initState();
    _transfer = CyclocksQrTransfer.fromBytes(widget.backup.bytes);
    _startAnimation();
  }

  @override
  void dispose() {
    _animationTimer?.cancel();
    super.dispose();
  }

  void _startAnimation() {
    _animationTimer?.cancel();
    if (!_isPlaying || _transfer.frames.length == 1) return;
    _animationTimer = Timer.periodic(const Duration(milliseconds: 850), (_) {
      if (!mounted) return;
      setState(() {
        _frameIndex = (_frameIndex + 1) % _transfer.frames.length;
      });
    });
  }

  void _toggleAnimation() {
    setState(() => _isPlaying = !_isPlaying);
    _startAnimation();
  }

  void _moveFrame(int offset) {
    setState(() {
      _frameIndex =
          (_frameIndex + offset + _transfer.frames.length) %
          _transfer.frames.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final frameCount = _transfer.frames.length;
    return Scaffold(
      appBar: AppBar(title: const Text('Cyclocks QR sync')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final qrSize = math.min(440.0, constraints.maxWidth - 48);
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Column(
                  children: [
                    Text(
                      'Scan this from Cyclocks on Android or iOS',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      frameCount == 1
                          ? 'Keep the QR code visible until the phone confirms '
                                'the import.'
                          : 'Keep the phone pointed at the screen while the QR '
                                'frames advance automatically.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Semantics(
                      label:
                          'Cyclocks QR frame ${_frameIndex + 1} of '
                          '$frameCount',
                      child: ColoredBox(
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: QrImageView(
                            key: ValueKey(_frameIndex),
                            data: _transfer.frames[_frameIndex],
                            version: QrVersions.auto,
                            errorCorrectionLevel: QrErrorCorrectLevel.L,
                            size: qrSize,
                            backgroundColor: Colors.white,
                            eyeStyle: const QrEyeStyle(color: Colors.black),
                            dataModuleStyle: const QrDataModuleStyle(
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      frameCount == 1
                          ? '${widget.backup.cyclockCount} Cyclocks in one QR code'
                          : 'Frame ${_frameIndex + 1} of $frameCount',
                      key: const Key('cyclocksQrFrameProgress'),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (frameCount > 1) ...[
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: (_frameIndex + 1) / frameCount,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            tooltip: 'Previous frame',
                            onPressed: () => _moveFrame(-1),
                            icon: const Icon(Icons.skip_previous),
                          ),
                          IconButton.filledTonal(
                            key: const Key('toggleCyclocksQrAnimation'),
                            tooltip: _isPlaying ? 'Pause' : 'Play',
                            onPressed: _toggleAnimation,
                            icon: Icon(
                              _isPlaying ? Icons.pause : Icons.play_arrow,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Next frame',
                            onPressed: () => _moveFrame(1),
                            icon: const Icon(Icons.skip_next),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 16),
                    Text(
                      cyclocksBackupDisclaimer,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
