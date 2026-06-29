import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HeadlineScreen extends StatefulWidget {
  const HeadlineScreen({super.key});
  @override
  State<HeadlineScreen> createState() => _HeadlineScreenState();
}

class _HeadlineScreenState extends State<HeadlineScreen> {
  final _controller = TextEditingController();
  _HeadlineResult? _result;

  static const _powerWords = [
    'secret','proven','guaranteed','shocking','revealed','truth','amazing','incredible',
    'essential','ultimate','free','new','now','today','exclusive','warning','best',
    'worst','never','always','instantly','boost','discover','unlock','master',
    'complete','powerful','simple','easy','fast','quick','urgent','important',
    'critical','vital','how','why','what','who','when','win','save','learn',
    'create','build','grow','launch','start','stop','avoid','fix','solve',
  ];

  _HeadlineResult _score(String headline) {
    if (headline.trim().isEmpty) return _HeadlineResult(0, [], '', []);

    final words = headline.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    final wordCount = words.length;
    final charCount = headline.length;
    final lower = headline.toLowerCase();

    final tips = <String>[];
    int score = 0;

    // Word count (ideal 6-9 words)
    if (wordCount >= 6 && wordCount <= 9) {
      score += 25;
    } else if (wordCount >= 5 && wordCount <= 11) {
      score += 15;
      if (wordCount < 6) tips.add('A bit short — try adding 1–2 more words for clarity.');
      if (wordCount > 9) tips.add('A bit long — try trimming to 6–9 words for impact.');
    } else {
      score += 5;
      if (wordCount < 5) tips.add('Too short — headlines under 5 words often lack context.');
      if (wordCount > 11) tips.add('Too long — readers scan headlines quickly. Aim for under 10 words.');
    }

    // Has a number
    if (RegExp(r'\d+').hasMatch(headline)) {
      score += 20;
    } else {
      tips.add('Add a specific number — "5 Ways to..." outperforms generic headlines.');
    }

    // Power words
    final foundPowerWords = <String>[];
    for (final pw in _powerWords) {
      if (lower.split(RegExp(r'\W+')).contains(pw)) {
        foundPowerWords.add(pw);
      }
    }
    if (foundPowerWords.isNotEmpty) {
      score += (foundPowerWords.length >= 2 ? 20 : 15);
    } else {
      tips.add('No power words detected. Words like "How", "Why", or "Best" boost clicks.');
    }

    // Question headline
    if (headline.trim().endsWith('?')) {
      score += 15;
    }

    // Character count (40–70 optimal for SEO)
    if (charCount >= 40 && charCount <= 70) {
      score += 20;
    } else if (charCount < 40) {
      score += 10;
      tips.add('Too brief for SEO — aim for 40–70 characters to rank better on search.');
    } else {
      score += 8;
      tips.add('A bit long for SEO — search engines truncate headlines over 70 characters.');
    }

    // Capitalisation (Title Case or sentence case)
    final titleCaseWords = words.where((w) => w.isNotEmpty && w[0] == w[0].toUpperCase()).length;
    if (titleCaseWords >= words.length * 0.6) {
      score += 0; // Title case is fine
    } else {
      tips.add('Consider title case or sentence case for a more polished look.');
    }

    score = score.clamp(0, 100);

    String verdict;
    if (score >= 80) {
      verdict = 'Excellent';
    } else if (score >= 60) {
      verdict = 'Good';
    } else if (score >= 40) {
      verdict = 'Fair';
    } else {
      verdict = 'Weak';
    }

    if (tips.isEmpty) tips.add('Great headline! All key criteria are met.');

    return _HeadlineResult(score, tips, verdict, foundPowerWords);
  }

  Color _scoreColor(int score) {
    if (score >= 80) return AppColors.green;
    if (score >= 60) return AppColors.gold;
    if (score >= 40) return const Color(0xFFE8A84C);
    return AppColors.accent;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Headline Scorer'),
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Container(height: 1, color: AppColors.border)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter your headline and get an instant score based on word count, power words, length, and more.',
              style: TextStyle(color: AppColors.muted, fontSize: 14, height: 1.6),
            ),
            const SizedBox(height: 24),

            // Input
            TextField(
              controller: _controller,
              maxLines: 3,
              style: const TextStyle(color: AppColors.white, fontSize: 16, height: 1.5),
              decoration: const InputDecoration(
                hintText: 'Type your headline here...',
                alignLabelWithHint: true,
              ),
              onChanged: (_) => setState(() => _result = _score(_controller.text)),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() => _result = _score(_controller.text)),
                    child: const Text('ANALYSE HEADLINE'),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () {
                    _controller.clear();
                    setState(() => _result = null);
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.border),
                    foregroundColor: AppColors.muted,
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  ),
                  child: const Text('CLEAR'),
                ),
              ],
            ),

            if (_result != null) ...[
              const SizedBox(height: 28),

              // Score card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: _scoreColor(_result!.score).withOpacity(0.4)),
                ),
                child: Column(
                  children: [
                    Text(
                      '${_result!.score}',
                      style: TextStyle(
                        color: _scoreColor(_result!.score),
                        fontSize: 72,
                        fontWeight: FontWeight.w200,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _result!.verdict.toUpperCase(),
                      style: TextStyle(
                        color: _scoreColor(_result!.score),
                        fontSize: 13,
                        letterSpacing: 4,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: LinearProgressIndicator(
                        value: _result!.score / 100,
                        backgroundColor: AppColors.surface2,
                        color: _scoreColor(_result!.score),
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ),

              // Power words found
              if (_result!.powerWords.isNotEmpty) ...[
                const SizedBox(height: 20),
                const Text('POWER WORDS FOUND', style: TextStyle(color: AppColors.gold, fontSize: 11, letterSpacing: 3, fontWeight: FontWeight.w500)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _result!.powerWords.map((w) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.goldDim,
                      borderRadius: BorderRadius.circular(2),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(w, style: const TextStyle(color: AppColors.gold, fontSize: 12)),
                  )).toList(),
                ),
              ],

              // Tips
              const SizedBox(height: 20),
              const Text('SUGGESTIONS', style: TextStyle(color: AppColors.muted, fontSize: 11, letterSpacing: 3, fontWeight: FontWeight.w500)),
              const SizedBox(height: 12),
              ..._result!.tips.map((tip) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Icon(Icons.info_outline, size: 15, color: AppColors.gold),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(tip, style: const TextStyle(color: AppColors.muted, fontSize: 13, height: 1.5))),
                  ],
                ),
              )),
            ],
          ],
        ),
      ),
    );
  }
}

class _HeadlineResult {
  final int score;
  final List<String> tips;
  final String verdict;
  final List<String> powerWords;
  const _HeadlineResult(this.score, this.tips, this.verdict, this.powerWords);
}
