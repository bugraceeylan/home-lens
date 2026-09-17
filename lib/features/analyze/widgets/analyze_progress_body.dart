import 'package:flutter/material.dart';
import 'package:home_lens/features/analyze/viewmodels/analyze_progress_step.dart';
import 'package:home_lens/features/analyze/widgets/analyze_progress_console.dart';
import 'package:home_lens/features/analyze/widgets/analyze_progress_radar.dart';
import 'package:home_lens/features/analyze/widgets/analyze_progress_status.dart';
import 'package:home_lens/features/analyze/widgets/analyze_progress_steps.dart';
import 'package:home_lens/features/analyze/widgets/analyze_progress_tip.dart';
import 'package:home_lens/features/main/widgets/main_bottom_nav.dart';
import 'package:home_lens/features/main/widgets/main_header.dart';

class AnalyzeProgressBody extends StatelessWidget {
  const AnalyzeProgressBody({
    required this.progressPercent,
    required this.stageIndex,
    required this.stageTotal,
    required this.steps,
    required this.etaKey,
    super.key,
  });

  final int progressPercent;
  final int stageIndex;
  final int stageTotal;
  final List<AnalyzeProgressStep> steps;
  final String etaKey;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        MainHeader.contentTopInset(context) + 8,
        20,
        MainBottomNav.contentBottomInset(context),
      ),
      children: [
        const AnalyzeProgressStatus(),
        Center(child: AnalyzeProgressRadar(progressPercent: progressPercent)),
        const SizedBox(height: 16),
        const AnalyzeProgressHeadline(),
        const SizedBox(height: 16),
        const AnalyzeProgressWarning(),
        const SizedBox(height: 24),
        AnalyzeProgressSteps(
          stageIndex: stageIndex,
          stageTotal: stageTotal,
          steps: steps,
        ),
        const SizedBox(height: 24),
        const AnalyzeProgressConsole(),
        const SizedBox(height: 24),
        AnalyzeProgressTip(progressPercent: progressPercent, etaKey: etaKey),
      ],
    );
  }
}
