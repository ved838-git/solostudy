// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:solostudy_client/solostudy_client.dart';

import '../theme/calm_theme.dart';

/// Adaptive, confidence-ramping Q&A drawer (Step 1: Confidence Check -> Step 2: Exam Question).
/// Uses warm amber hints & emerald confirmations—never harsh red.
class AdaptiveQaDrawer extends StatefulWidget {
  final StudyChunkResponse chunk;
  final String? bannerMessage;
  final bool hasNextChunk;
  final VoidCallback onClose;
  final VoidCallback onNextConcept;

  const AdaptiveQaDrawer({
    super.key,
    required this.chunk,
    required this.hasNextChunk,
    required this.onClose,
    required this.onNextConcept,
    this.bannerMessage,
  });

  @override
  State<AdaptiveQaDrawer> createState() => _AdaptiveQaDrawerState();
}

class _AdaptiveQaDrawerState extends State<AdaptiveQaDrawer> {
  int _step = 1; // 1 = Confidence Question, 2 = Exam Question
  int? _selectedIndex;
  bool _submitted = false;

  void _selectOption(int index) {
    setState(() {
      _selectedIndex = index;
      _submitted = true;
    });
  }

  void _retry() {
    setState(() {
      _selectedIndex = null;
      _submitted = false;
    });
  }

  void _goToExamQuestion() {
    setState(() {
      _step = 2;
      _selectedIndex = null;
      _submitted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isStep1 = _step == 1;
    final question = isStep1
        ? widget.chunk.confidenceQuestion.question
        : widget.chunk.examQuestion.question;
    final options = isStep1
        ? widget.chunk.confidenceQuestion.options
        : widget.chunk.examQuestion.options;
    final correctIndex = isStep1
        ? widget.chunk.confidenceQuestion.correctIndex
        : widget.chunk.examQuestion.correctIndex;
    final isCorrect = _submitted && _selectedIndex == correctIndex;
    final isIncorrect = _submitted && _selectedIndex != correctIndex;

    return Container(
      decoration: const BoxDecoration(
        color: CalmColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(top: BorderSide(color: CalmColors.border, width: 1.5)),
      ),
      padding: const EdgeInsets.fromLTRB(28, 20, 28, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Handle & header
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      color: CalmColors.border,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),

                if (widget.bannerMessage != null) ...[
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: CalmColors.sky.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: CalmColors.sky.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.wb_twilight_rounded,
                          color: CalmColors.sky,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            widget.bannerMessage!,
                            style: const TextStyle(
                              color: CalmColors.textPrimary,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: (isStep1 ? CalmColors.sky : CalmColors.emerald)
                            .withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        isStep1
                            ? 'Step 1 of 2 • Low-Stakes Intuition Check'
                            : 'Step 2 of 2 • Exam-Style Recall',
                        style: TextStyle(
                          color: isStep1 ? CalmColors.sky : CalmColors.emerald,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: widget.onClose,
                      icon: const Icon(
                        Icons.close_rounded,
                        color: CalmColors.textMuted,
                      ),
                      tooltip: 'Close practice drawer',
                    ),
                  ],
                ),

                const SizedBox(height: 14),
                Text(
                  question,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: CalmColors.textPrimary,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 20),
                ...List.generate(options.length, (i) {
                  final label = String.fromCharCode(65 + i);
                  final isSelected = _selectedIndex == i;
                  Color borderColor = CalmColors.border;
                  Color bgColor = CalmColors.bg.withValues(alpha: 0.55);

                  if (_submitted && isSelected) {
                    if (i == correctIndex) {
                      borderColor = CalmColors.emerald;
                      bgColor = CalmColors.emerald.withValues(alpha: 0.14);
                    } else {
                      borderColor = CalmColors.amber;
                      bgColor = CalmColors.amber.withValues(alpha: 0.14);
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: isCorrect ? null : () => _selectOption(i),
                      borderRadius: BorderRadius.circular(14),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: borderColor, width: 1.4),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: CalmColors.surfaceElevated,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                label,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: CalmColors.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                options[i],
                                style: const TextStyle(
                                  color: CalmColors.textPrimary,
                                  fontSize: 15,
                                  height: 1.4,
                                ),
                              ),
                            ),
                            if (_submitted && isSelected && i == correctIndex)
                              const Icon(
                                Icons.check_circle_rounded,
                                color: CalmColors.emerald,
                              ),
                            if (_submitted && isSelected && i != correctIndex)
                              const Icon(
                                Icons.lightbulb_outline_rounded,
                                color: CalmColors.amber,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),

                // Calm Feedback Box
                if (isCorrect) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: CalmColors.emerald.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: CalmColors.emerald.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.verified_rounded,
                              color: CalmColors.emerald,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              isStep1
                                  ? 'Spot on! Your intuition is locked in.'
                                  : 'Nailed it! You are exam-ready on this concept.',
                              style: const TextStyle(
                                color: CalmColors.emerald,
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          children: [
                            if (isStep1)
                              FilledButton.icon(
                                onPressed: _goToExamQuestion,
                                icon: const Icon(Icons.school_rounded, size: 18),
                                label: const Text('Try Exam Question'),
                              ),
                            if (widget.hasNextChunk)
                              OutlinedButton.icon(
                                onPressed: () {
                                  widget.onClose();
                                  widget.onNextConcept();
                                },
                                icon: const Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 18,
                                ),
                                label: const Text('Next Concept'),
                              )
                            else
                              OutlinedButton(
                                onPressed: widget.onClose,
                                child: const Text('Continue'),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],

                if (isIncorrect) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: CalmColors.amber.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: CalmColors.amber.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.auto_awesome_rounded,
                              color: CalmColors.amber,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              isStep1
                                  ? 'Gentle Hint — No rush at all'
                                  : 'Simpler Analogy — Let\'s make it click',
                              style: const TextStyle(
                                color: CalmColors.amber,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isStep1
                              ? widget.chunk.confidenceQuestion.gentleHint
                              : widget
                                    .chunk
                                    .examQuestion
                                    .simplifiedReexplanation,
                          style: const TextStyle(
                            color: CalmColors.textPrimary,
                            fontSize: 14.5,
                            height: 1.55,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 10,
                          children: [
                            OutlinedButton.icon(
                              onPressed: _retry,
                              icon: const Icon(Icons.refresh_rounded, size: 17),
                              label: const Text('Try Again'),
                            ),
                            if (!isStep1 && widget.hasNextChunk)
                              TextButton(
                                onPressed: () {
                                  widget.onClose();
                                  widget.onNextConcept();
                                },
                                child: const Text('Move to Next Concept'),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
