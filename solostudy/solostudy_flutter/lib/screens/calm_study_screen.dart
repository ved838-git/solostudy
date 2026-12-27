import 'dart:typed_data';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:solostudy_client/solostudy_client.dart';

import '../client.dart';
import '../services/web_bridge.dart';
import '../theme/calm_theme.dart';
import '../widgets/focus_overlay.dart';
import '../widgets/qa_drawer.dart';

class CalmStudyScreen extends StatefulWidget {
  const CalmStudyScreen({super.key});

  @override
  State<CalmStudyScreen> createState() => _CalmStudyScreenState();
}

class _CalmStudyScreenState extends State<CalmStudyScreen> {
  static const List<String> _languages = [
    'Hindi',
    'English',
    'Bengali',
    'Tamil',
    'Telugu',
    'Marathi',
  ];

  static const String _sampleLectureText = '''
Thermodynamics and Entropy in Closed Systems.
The First Law of Thermodynamics states that total internal energy change ΔU = Q - W, where Q is heat supplied to the system and W is mechanical work performed by the system. In an adiabatic process, Q = 0 so ΔU = -W, meaning any expansion work cools the working gas immediately. For an ideal gas undergoing reversible isothermal expansion at temperature T = 300 K, work is computed by integrating pressure over volume: W = ∫ P dV = n * R * T * ln(V2 / V1), where R = 8.314 J/(mol·K).

The Second Law introduces entropy S, defined differentially as dS = δQ_rev / T. Across any spontaneous irreversible transformation in an isolated system, total entropy strictly increases: ΔS_universe = ΔS_system + ΔS_surroundings >= 0. Statistical mechanics connects macroscopic thermodynamics to microscopic configurations through Boltzmann's relation S = k_B * ln(W_microstates), where k_B = 1.38 * 10^-23 J/K and W_microstates counts equivalent quantum arrangements.

Because heat engines operate between a high-temperature reservoir T_H and a cold sink T_C, Carnot proved that maximum thermal efficiency η = 1 - (T_C / T_H) * 100%. No real engine can achieve 100% conversion of heat into work unless T_C = 0 K, which the Third Law of Thermodynamics demonstrates is unattainable in any finite number of thermodynamic steps. Understanding these energy conservation and irreversibility principles lets engineers evaluate power plants, refrigerators, chemical equilibrium, and biochemical ATP synthesis with clarity.

In practical exam problems, always identify whether the system is isothermal, isobaric, isochoric, or adiabatic first. Once the boundary constraint is clear, substitute the matching relation into ΔU = Q - W and verify the sign convention: heat entering the system is positive, and work done by the gas during expansion is positive. Checking units in Joules and Kelvin prevents 90% of common exam mistakes.
''';

  String _selectedLanguage = 'Hindi';
  UploadPdfResponse? _session;
  int _currentChunkIndex = 0;
  StudyChunkResponse? _currentChunk;
  final Set<int> _completedChunks = {};

  bool _isUploading = false;
  bool _isLoadingChunk = false;
  String? _statusMessage;

  // Audio playback state
  double _audioPos = 0;
  double _audioDur = 0;
  bool _isPlaying = false;

  // Focus Guard state (opt-in, default OFF)
  bool _focusGuardEnabled = false;
  bool _showLookAwayOverlay = false;
  bool _isQaDrawerOpen = false;

  @override
  void initState() {
    super.initState();
    CalmWebBridge.setAudioCallbacks(
      onProgress: (cur, dur, playing) {
        if (!mounted) return;
        setState(() {
          _audioPos = cur;
          _audioDur = dur;
          _isPlaying = playing;
        });
      },
      onEnded: _handleAudioEnded,
    );
  }

  @override
  void dispose() {
    CalmWebBridge.stopAudio();
    CalmWebBridge.stopFocusGuard();
    super.dispose();
  }

  void _handleAudioEnded() {
    if (!mounted) return;
    final chunk = _currentChunk;
    if (chunk != null) {
      setState(() => _completedChunks.add(chunk.chunkIndex));
      // Density-Aware Auto-Trigger: high-density chunks automatically open Q&A
      if (chunk.density == 'high' && !_isQaDrawerOpen) {
        _openQaDrawer(
          bannerMessage:
              'Deep concept finished — let\'s lock it in with a gentle check.',
        );
      }
    }
  }

  Future<void> _pickAndUploadPdf() async {
    final picked = await CalmWebBridge.pickPdfFile();
    if (picked == null || !mounted) return;

    CalmWebBridge.stopAudio();
    setState(() {
      _isUploading = true;
      _statusMessage = null;
      _showLookAwayOverlay = false;
    });

    try {
      final byteData = ByteData.sublistView(picked.bytes);
      final resp = await client.study.uploadPdf(picked.fileName, byteData);
      if (!mounted) return;
      setState(() {
        _session = resp;
        _currentChunkIndex = 0;
        _completedChunks.clear();
        _isUploading = false;
      });
      await _loadChunk(0);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isUploading = false;
        _statusMessage = 'Could not process PDF: $e';
      });
    }
  }

  Future<void> _startSampleSession() async {
    CalmWebBridge.stopAudio();
    setState(() {
      _isUploading = true;
      _statusMessage = null;
      _showLookAwayOverlay = false;
    });

    try {
      final resp = await client.study.uploadStudyText(
        'Thermodynamics_Quick_Sprint.pdf',
        _sampleLectureText,
      );
      if (!mounted) return;
      setState(() {
        _session = resp;
        _currentChunkIndex = 0;
        _completedChunks.clear();
        _isUploading = false;
      });
      await _loadChunk(0);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isUploading = false;
        _statusMessage = 'Could not start sample sprint: $e';
      });
    }
  }

  Future<void> _loadChunk(int index) async {
    final session = _session;
    if (session == null) return;

    CalmWebBridge.stopAudio();
    setState(() {
      _currentChunkIndex = index;
      _isLoadingChunk = true;
      _statusMessage = null;
      _showLookAwayOverlay = false;
      _audioPos = 0;
      _audioDur = 0;
      _isPlaying = false;
    });

    try {
      final resp = await client.study.generateStudyChunk(
        session.sessionId,
        index,
        _selectedLanguage,
      );
      if (!mounted) return;
      setState(() {
        _currentChunk = resp;
        _isLoadingChunk = false;
      });

      CalmWebBridge.loadAudio(
        audioBase64: resp.audioBase64,
        fallbackText: resp.explanationNative,
        language: _selectedLanguage,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoadingChunk = false;
        _statusMessage = 'Could not prepare this concept right now: $e';
      });
    }
  }

  Future<void> _onLanguageChanged(String? nextLang) async {
    if (nextLang == null || nextLang == _selectedLanguage) return;
    setState(() => _selectedLanguage = nextLang);
    if (_session != null) {
      await _loadChunk(_currentChunkIndex);
    }
  }

  Future<void> _toggleFocusGuard(bool enabled) async {
    if (!enabled) {
      CalmWebBridge.stopFocusGuard();
      setState(() {
        _focusGuardEnabled = false;
        _showLookAwayOverlay = false;
      });
      return;
    }

    final error = await CalmWebBridge.startFocusGuard(
      onDistracted: () {
        if (!mounted) return;
        CalmWebBridge.pauseAudio();
        setState(() => _showLookAwayOverlay = true);
      },
      onFatigue: () {
        if (!mounted || _currentChunk == null || _isQaDrawerOpen) return;
        CalmWebBridge.pauseAudio();
        _openQaDrawer(
          bannerMessage:
              'Quick brain wake-up! Let\'s try a quick intuition check.',
        );
      },
    );

    if (!mounted) return;
    if (error != null && error.isNotEmpty) {
      setState(() {
        _focusGuardEnabled = false;
        _statusMessage = error;
      });
    } else {
      setState(() {
        _focusGuardEnabled = true;
        _statusMessage = null;
      });
    }
  }

  Future<void> _openQaDrawer({String? bannerMessage}) async {
    final chunk = _currentChunk;
    final session = _session;
    if (chunk == null || session == null || _isQaDrawerOpen) return;

    CalmWebBridge.pauseAudio();
    setState(() => _isQaDrawerOpen = true);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(ctx).size.height * 0.12,
        ),
        child: AdaptiveQaDrawer(
          chunk: chunk,
          bannerMessage: bannerMessage,
          hasNextChunk: _currentChunkIndex + 1 < session.totalChunks,
          onClose: () => Navigator.of(ctx).pop(),
          onNextConcept: _goToNextConcept,
        ),
      ),
    );

    if (mounted) {
      setState(() => _isQaDrawerOpen = false);
    }
  }

  void _goToNextConcept() {
    final session = _session;
    if (session == null) return;
    setState(() => _completedChunks.add(_currentChunkIndex));
    if (_currentChunkIndex + 1 < session.totalChunks) {
      _loadChunk(_currentChunkIndex + 1);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: CalmColors.surfaceElevated,
          content: const Text(
            'Sprint complete! Take a 5-minute breather — you earned it.',
            style: TextStyle(color: CalmColors.emerald),
          ),
        ),
      );
    }
  }

  int get _progressPercent {
    final session = _session;
    if (session == null || session.totalChunks == 0) return 0;
    final done = _completedChunks.length;
    final activeProgress = ((_currentChunkIndex + 1) / session.totalChunks);
    final completedRatio = done / session.totalChunks;
    final best = completedRatio > activeProgress ? completedRatio : activeProgress;
    return (best * 100).round().clamp(0, 100);
  }

  String _formatTime(double seconds) {
    final total = seconds.isFinite && seconds > 0 ? seconds.floor() : 0;
    final m = total ~/ 60;
    final s = total % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CalmColors.bg,
      body: Stack(
        children: [
          Column(
            children: [
              _buildTopBar(),
              if (_session != null) _buildProgressStrip(),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 28,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 780),
                      child: _buildBodyContent(),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (_showLookAwayOverlay)
            FocusRewindOverlay(
              onReviseAndResume: () {
                setState(() => _showLookAwayOverlay = false);
                CalmWebBridge.rewindAudioSeconds(25);
                CalmWebBridge.playAudio();
              },
              onWrapUpQuestions: () {
                setState(() => _showLookAwayOverlay = false);
                _openQaDrawer(
                  bannerMessage:
                      'Welcome back! Let\'s do a quick wrap-up check on what you just covered.',
                );
              },
              onDismiss: () => setState(() => _showLookAwayOverlay = false),
            ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: const BoxDecoration(
        color: CalmColors.bg,
        border: Border(bottom: BorderSide(color: CalmColors.border, width: 1)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Wrap(
            spacing: 16,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.spaceBetween,
            children: [
              // Brand
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: CalmColors.sky.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: CalmColors.sky.withValues(alpha: 0.35),
                      ),
                    ),
                    child: const Icon(
                      Icons.spa_rounded,
                      color: CalmColors.sky,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CalmStudy AI',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: CalmColors.textPrimary,
                        ),
                      ),
                      const Text(
                        'Vernacular, Panic-Proof Study Companion',
                        style: TextStyle(
                          fontSize: 12,
                          color: CalmColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Controls
              Wrap(
                spacing: 12,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  // Language selector
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: CalmColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: CalmColors.border),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedLanguage,
                        dropdownColor: CalmColors.surface,
                        icon: const Icon(
                          Icons.translate_rounded,
                          size: 18,
                          color: CalmColors.sky,
                        ),
                        style: const TextStyle(
                          color: CalmColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        items: _languages
                            .map(
                              (lang) => DropdownMenuItem(
                                value: lang,
                                child: Text(lang),
                              ),
                            )
                            .toList(),
                        onChanged: _onLanguageChanged,
                      ),
                    ),
                  ),

                  // Upload PDF Button
                  FilledButton.icon(
                    onPressed: _isUploading ? null : _pickAndUploadPdf,
                    icon: const Icon(Icons.upload_file_rounded, size: 18),
                    label: Text(_isUploading ? 'Processing...' : 'Upload PDF'),
                  ),

                  // Focus Guard Opt-In Toggle
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _focusGuardEnabled
                          ? CalmColors.emerald.withValues(alpha: 0.12)
                          : CalmColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _focusGuardEnabled
                            ? CalmColors.emerald.withValues(alpha: 0.45)
                            : CalmColors.border,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _focusGuardEnabled
                              ? Icons.videocam_rounded
                              : Icons.videocam_off_rounded,
                          size: 18,
                          color: _focusGuardEnabled
                              ? CalmColors.emerald
                              : CalmColors.textMuted,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Focus Guard (Local Camera)',
                          style: TextStyle(
                            fontSize: 13,
                            color: CalmColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Switch.adaptive(
                          value: _focusGuardEnabled,
                          activeTrackColor: CalmColors.emerald,
                          onChanged: _toggleFocusGuard,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressStrip() {
    final session = _session!;
    final pct = _progressPercent;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      color: CalmColors.surface.withValues(alpha: 0.5),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 780),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Session Progress: $pct%',
                    style: const TextStyle(
                      color: CalmColors.sky,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    session.fileName,
                    style: const TextStyle(
                      color: CalmColors.textMuted,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: pct / 100.0,
                  minHeight: 7,
                  backgroundColor: CalmColors.border,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    CalmColors.sky,
                  ),
                ),
              ),
              if (session.chunksMeta.length > 1) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: session.chunksMeta.map((meta) {
                    final isCurrent = meta.chunkIndex == _currentChunkIndex;
                    final isDone = _completedChunks.contains(meta.chunkIndex);
                    return InkWell(
                      onTap: _isLoadingChunk
                          ? null
                          : () => _loadChunk(meta.chunkIndex),
                      borderRadius: BorderRadius.circular(99),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? CalmColors.sky.withValues(alpha: 0.2)
                              : isDone
                              ? CalmColors.emerald.withValues(alpha: 0.14)
                              : CalmColors.surface,
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(
                            color: isCurrent
                                ? CalmColors.sky
                                : isDone
                                ? CalmColors.emerald.withValues(alpha: 0.5)
                                : CalmColors.border,
                          ),
                        ),
                        child: Text(
                          'Concept ${meta.chunkIndex + 1}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isCurrent
                                ? CalmColors.sky
                                : isDone
                                ? CalmColors.emerald
                                : CalmColors.textMuted,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBodyContent() {
    if (_isUploading) {
      return _buildLoadingCard(
        'Reading your PDF calmly & slicing it into bite-sized concepts...',
      );
    }

    if (_session == null) {
      return _buildWelcomeCard();
    }

    if (_isLoadingChunk || _currentChunk == null) {
      return _buildLoadingCard(
        'Preparing your calm explanation in $_selectedLanguage...',
      );
    }

    return _buildConceptCard(_currentChunk!);
  }

  Widget _buildWelcomeCard() {
    return Column(
      children: [
        if (_statusMessage != null) _buildAmberNotice(_statusMessage!),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(36),
          decoration: BoxDecoration(
            color: CalmColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: CalmColors.border),
          ),
          child: Column(
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: CalmColors.sky.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.auto_stories_rounded,
                  color: CalmColors.sky,
                  size: 34,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Turn dense study PDFs into calm, native-language sprints.',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: CalmColors.textPrimary,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'No intimidating page counts. No robotic translations. Upload any English textbook or lecture PDF to get analogy-first explanations, natural regional audio, adaptive confidence checks, and optional 100% local focus tracking.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15.5,
                  color: CalmColors.textSecondary,
                  height: 1.65,
                ),
              ),
              const SizedBox(height: 28),
              Wrap(
                spacing: 14,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: _pickAndUploadPdf,
                    icon: const Icon(Icons.upload_file_rounded),
                    label: const Text('Upload Study PDF'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _startSampleSession,
                    icon: const Icon(Icons.play_circle_outline_rounded),
                    label: const Text('Try Sample Lecture'),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Wrap(
                spacing: 12,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: const [
                  _FeatureChip(
                    icon: Icons.translate_rounded,
                    label: '6 Regional Languages',
                  ),
                  _FeatureChip(
                    icon: Icons.headphones_rounded,
                    label: 'Neural TTS Audio',
                  ),
                  _FeatureChip(
                    icon: Icons.psychology_alt_rounded,
                    label: 'Confidence-Ramping Q&A',
                  ),
                  _FeatureChip(
                    icon: Icons.shield_outlined,
                    label: '100% Local Focus Guard',
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingCard(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 56),
      decoration: BoxDecoration(
        color: CalmColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: CalmColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 42,
            height: 42,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: CalmColors.sky,
            ),
          ),
          const SizedBox(height: 22),
          Text(
            message,
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: CalmColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Take a deep breath — one calm concept at a time.',
            style: TextStyle(color: CalmColors.textMuted, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildConceptCard(StudyChunkResponse chunk) {
    final session = _session!;
    final hasNext = _currentChunkIndex + 1 < session.totalChunks;

    final (densityLabel, densityColor) = switch (chunk.density) {
      'high' => ('Deep Concept', CalmColors.amber),
      'medium' => ('Moderate', CalmColors.sky),
      _ => ('Light', CalmColors.emerald),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_statusMessage != null) _buildAmberNotice(_statusMessage!),
        if (chunk.warning != null && chunk.warning!.isNotEmpty)
          _buildAmberNotice(chunk.warning!),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: CalmColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: CalmColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Density badge + language chip
              Wrap(
                spacing: 10,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: densityColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(
                        color: densityColor.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.bolt_rounded, size: 15, color: densityColor),
                        const SizedBox(width: 5),
                        Text(
                          densityLabel,
                          style: TextStyle(
                            color: densityColor,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: CalmColors.bg.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(color: CalmColors.border),
                    ),
                    child: Text(
                      '$_selectedLanguage • ${chunk.ttsEngine == 'edge-tts' ? 'Neural Voice' : 'Browser Voice'}',
                      style: const TextStyle(
                        color: CalmColors.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  if (chunk.density == 'high')
                    const Text(
                      'Auto-check after audio',
                      style: TextStyle(
                        color: CalmColors.amber,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 16),
              Text(
                chunk.chunkTitle,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: CalmColors.textPrimary,
                  height: 1.3,
                ),
              ),

              const SizedBox(height: 20),

              // Smooth Audio Player Card
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: CalmColors.bg.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: CalmColors.border),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton.filled(
                          onPressed: () {
                            if (_isPlaying) {
                              CalmWebBridge.pauseAudio();
                            } else {
                              CalmWebBridge.playAudio();
                            }
                          },
                          style: IconButton.styleFrom(
                            backgroundColor: CalmColors.sky,
                            foregroundColor: CalmColors.bg,
                          ),
                          icon: Icon(
                            _isPlaying
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            size: 26,
                          ),
                          tooltip: _isPlaying ? 'Pause audio' : 'Listen calmly',
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton.icon(
                          onPressed: () => CalmWebBridge.rewindAudio10s(),
                          icon: const Icon(Icons.replay_10_rounded, size: 18),
                          label: const Text('-10s'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SliderTheme(
                                data: SliderTheme.of(context).copyWith(
                                  trackHeight: 4,
                                  thumbShape: const RoundSliderThumbShape(
                                    enabledThumbRadius: 6,
                                  ),
                                  activeTrackColor: CalmColors.sky,
                                  inactiveTrackColor: CalmColors.border,
                                  thumbColor: CalmColors.sky,
                                ),
                                child: Slider(
                                  value: _audioDur > 0
                                      ? _audioPos.clamp(0, _audioDur)
                                      : 0,
                                  max: _audioDur > 0 ? _audioDur : 1,
                                  onChanged: _audioDur > 0
                                      ? (v) => CalmWebBridge.seekAudio(v)
                                      : null,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _formatTime(_audioPos),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: CalmColors.textMuted,
                                      ),
                                    ),
                                    Text(
                                      _audioDur > 0
                                          ? _formatTime(_audioDur)
                                          : (_isPlaying
                                                ? 'Speaking...'
                                                : 'Ready to listen'),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: CalmColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Native Explanation
              Text(
                chunk.explanationNative,
                style: const TextStyle(
                  fontSize: 16.5,
                  color: CalmColors.textPrimary,
                  height: 1.75,
                ),
              ),

              const SizedBox(height: 24),

              // Key Takeaways
              Text(
                'Key Takeaways',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: CalmColors.sky,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 12),
              ...chunk.keyTakeaways.map(
                (point) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: CalmColors.bg.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: CalmColors.border.withValues(alpha: 0.8),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.check_circle_outline_rounded,
                            size: 18,
                            color: CalmColors.emerald,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            point,
                            style: const TextStyle(
                              fontSize: 14.5,
                              color: CalmColors.textSecondary,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
              const Divider(color: CalmColors.border),
              const SizedBox(height: 18),

              // Action buttons
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _openQaDrawer(),
                    icon: const Icon(
                      Icons.quiz_outlined,
                      color: CalmColors.sky,
                    ),
                    label: const Text('Practice Check'),
                  ),
                  FilledButton.icon(
                    onPressed: _goToNextConcept,
                    icon: Icon(
                      hasNext
                          ? Icons.arrow_forward_rounded
                          : Icons.celebration_rounded,
                    ),
                    label: Text(hasNext ? 'Next Concept' : 'Complete Sprint'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAmberNotice(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: CalmColors.amber.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CalmColors.amber.withValues(alpha: 0.45)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: CalmColors.amber,
            size: 19,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: CalmColors.textPrimary,
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: CalmColors.bg.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: CalmColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: CalmColors.sky),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              color: CalmColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
