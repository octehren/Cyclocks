import 'package:flutter/material.dart';
import 'package:cyclocks/l10n/l10n.dart';

class InstructionsScreen extends StatelessWidget {
  const InstructionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.instructions)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.howToUseCyclock,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildInstructionStep(
              number: 1,
              title: l10n.whatAreCyclocks,
              description: l10n.whatAreCyclocksDescription,
            ),
            _buildInstructionStep(
              number: 2,
              title: l10n.browseCyclocks,
              description: l10n.browseCyclocksDescription,
            ),

            _buildInstructionStep(
              number: 3,
              title: l10n.createCustomCyclocks,
              description: l10n.createCustomCyclocksDescription,
            ),

            _buildInstructionStep(
              number: 4,
              title: l10n.cyclockStructure,
              description: l10n.cyclockStructureDescription,
            ),

            _buildInstructionStep(
              number: 5,
              title: l10n.fuseTimer,
              description: l10n.fuseTimerDescription,
            ),

            _buildInstructionStep(
              number: 6,
              title: l10n.timerStages,
              description: l10n.timerStagesDescription,
            ),

            _buildInstructionStep(
              number: 7,
              title: l10n.cycles,
              description: l10n.cyclesDescription,
            ),

            _buildInstructionStep(
              number: 8,
              title: l10n.runningCyclocks,
              description: l10n.runningCyclocksDescription,
            ),

            _buildInstructionStep(
              number: 9,
              title: l10n.settings,
              description: l10n.settingsDescription,
            ),

            const SizedBox(height: 24),
            Text(
              l10n.defaultCyclocks,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            _buildDefaultCyclockInfo(
              name: l10n.pomodoro,
              description: l10n.pomodoroDescription,
            ),

            _buildDefaultCyclockInfo(
              name: l10n.squats,
              description: l10n.squatsDescription,
            ),

            _buildDefaultCyclockInfo(
              name: l10n.stretching,
              description: l10n.stretchingDescription,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInstructionStep({
    required int number,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.blue,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultCyclockInfo({
    required String name,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 4),
          Text(description, style: TextStyle(color: Colors.blue[700])),
        ],
      ),
    );
  }
}
