// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/calm_theme.dart';

/// Gentle overlay triggered with a soft beep by local MediaPipe Focus Guard
/// when the student is out of focus for > 15 seconds while audio is playing.
/// Offers two calm recovery choices: revise 25 seconds back, or jump into
/// quick wrap-up questions.
class FocusRewindOverlay extends StatelessWidget {
  final VoidCallback onReviseAndResume;
  final VoidCallback onWrapUpQuestions;
  final VoidCallback onDismiss;

  const FocusRewindOverlay({
    super.key,
    required this.onReviseAndResume,
    required this.onWrapUpQuestions,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: CalmColors.bg.withValues(alpha: 0.84),
        alignment: Alignment.center,
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: CalmColors.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: CalmColors.sky.withValues(alpha: 0.45),
                width: 1.4,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 36,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: CalmColors.amber.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: CalmColors.amber.withValues(alpha: 0.4),
                    ),
                  ),
                  child: const Icon(
                    Icons.notifications_active_outlined,
                    color: CalmColors.amber,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Looks like you drifted off for a moment.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: CalmColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'No worries — we paused after 15 seconds out of focus so you don\'t miss anything. Choose how you\'d like to pick back up:',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: CalmColors.textSecondary,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onReviseAndResume,
                    icon: const Icon(Icons.replay_rounded, size: 20),
                    label: const Text('Revise Last 25s & Resume'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onWrapUpQuestions,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: CalmColors.emerald.withValues(alpha: 0.65),
                      ),
                      foregroundColor: CalmColors.emerald,
                    ),
                    icon: const Icon(Icons.quiz_outlined, size: 20),
                    label: const Text('Go to Quick Wrap-Up Questions'),
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: onDismiss,
                  child: const Text(
                    'Stay Paused',
                    style: TextStyle(color: CalmColors.textMuted),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
