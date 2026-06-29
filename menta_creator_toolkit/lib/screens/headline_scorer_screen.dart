import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/power_words.dart';
import '../widgets/common_widgets.dart';

class HeadlineResult {
  final int totalScore;
  final int wordCount;
  final bool optimalLength;
  final int powerWordCount;
  final List<String> foundPowerWords;
  final List<String> suggestions;
  final String grade;
  final Color gradeColor;

  HeadlineResult({
    required this.totalScore,
    required this.wordCount,
    required this.optimalLength,
    required this.powerWordCount,
    required this.foundPowerWords,
    required this.suggestions,
    required this.grade,
    required this.gradeColor,
  });
}

class HeadlineScorerScreen extends StatefulWidget {
  const HeadlineScorerScreen({super.key});

  @override
  State<HeadlineScorerScreen> createState() => _HeadlineScorerScreenState();
}

class _HeadlineScorerScreenState extends State<HeadlineScorerScreen> {
  final TextEditingController _controller = TextEditingController();
  HeadlineResult? _result;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  HeadlineResult _analyseHeadline(String headline) {
    final words = headline.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    final wordCount = words.length;
    final lower = headline.toLowerCase();
    final lowerWords = words.map((w) => w.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '')).toList();

    int score = 0;
    List<String> suggestions = [];
    List<String> foundPowerWords = [];

    // 1. Word count (optimal: 6–12 words)
    bool optimalLength = wordCount >= 6 && wordCount <= 12;
    if (wordCount < 4) {
      score += 5;
      suggestions.add('Too short — add more context. Aim for 6–12 words.');
    } else if (wordCount >= 6 && wordCount <= 12) {
      score += 25;
    } else if (wordCount > 12 && wordCount <= 16) {
      score += 15;
      suggestions.add('Slightly long. Try trimming to under 12 words.');
    } else {
      score += 5;
      suggestions.add('Too long. Readers scan headlines — cut to 12 words or fewer.');
    }

    // 2. Power words
    final allPower = [
      ...PowerWordsData.emotional,
      ...PowerWordsData.curiosity,
      ...PowerWordsData.action,
      ...PowerWordsData.urgency,
    ];

    for (final word in lowerWords) {
      if (allPower.contains(word) && !foundPowerWords.contains(word)) {
        foundPowerWords.add(word);
      }
    }
    int powerScore = (foundPowerWords.length * 10).clamp(0, 25);
    score += powerScore;
    if (foundPowerWords.isEmpty) {
      suggestions.add('No power words found. Add words that trigger emotion or curiosity.');
    }

    // 3. Numbers in headline
    final hasNumber = RegExp(r'\d').hasMatch(headline);
    if (hasNumber) {
      score += 10;
    } else {
      suggestions.add('Consider adding a number — e.g. "5 Ways...", "3 Reasons...". Numbers increase click-through.');
    }

    // 4. Starts with strong word
    if (words.isNotEmpty) {
      final firstWord = words[0].toLowerCase();
      if (PowerWordsData.action.contains(firstWord) || PowerWordsData.curiosity.contains(firstWord)) {
        score += 15;
      } else {
        suggestions.add('Start with a strong action or curiosity word for immediate impact.');
      }
    }

    // 5. Character length (optimal: 50–70 chars)
    final charCount = headline.trim().length;
    if (charCount >= 40 && charCount <= 70) {
      score += 15;
    } else if (charCount < 40) {
      suggestions.add('Headline is short ($charCount chars). For SEO, aim for 50–70 characters.');
    } else {
      suggestions.add('Headline is long ($charCount chars). For SEO and display, keep under 70 characters.');
    }

    // 6. Question headline bonus
    if (headline.trim().endsWith('?')) {
      score += 5;
    }

    // 7. Weak words penalty
    int weakCount = 0;
    for (final weak in PowerWordsData.weakWords) {
      if (lower.contains(weak)) weakCount++;
    }
    if (weakCount > 0) {
      score = (score - weakCount * 3).clamp(0, 100);
      suggestions.add('Found weak filler words. Cut them for a tighter headline.');
    }

    // Cap score
    score = score.clamp(0, 100);

    // Grade
    String grade;
    Color gradeColor;
    if (score >= 80) {
      grade = 'Excellent';
      gradeColor = AppTheme.green;
    } else if (score >= 60) {
      grade = 'Good';
      gradeColor = const Color(0xFF8BC34A);
    } else if (score >= 40) {
      grade = 'Average';
      gradeColor = AppTheme.gold;
    } else {
      grade = 'Needs Work';
      gradeColor = AppTheme.accent;
    }

    if (suggestions.isEmpty) {
      suggestions.add('Great headline! Strong length, power words, and clarity.');
    }

    return HeadlineResult(
      totalScore: score,
      wordCount: wordCount,
      optimalLength: optimalLength,
      powerWordCount: foundPowerWords.length,
      foundPowerWords: foundPowerWords,
      suggestions: suggestions,
      grade: grade,
      gradeColor: gradeColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Headline Scorer')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionLabel('Enter your headline'),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              maxLines: 3,
              minLines: 1,
              style: const TextStyle(color: AppTheme.white, fontSize: 16, height: 1.5),
              decoration: const InputDecoration(
                hintText: 'e.g. How African Startups Are Quietly Changing Global Finance',
                contentPadding: EdgeInsets.all(16),
              ),
              onChanged: (val) {
                if (val.trim().length > 3) {
                  setState(() => _result = _analyseHeadline(val));
                } else {
                  setState(() => _result = null);
                }
              },
            ),
            const SizedBox(height: 24),

            if (_result != null) ...[
              // Score card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  border: Border.all(color: AppTheme.border),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${_result!.totalScore}',
                              style: TextStyle(
                                color: _result!.gradeColor,
                                fontSize: 52,
                                fontWeight: FontWeight.w700,
                                height: 1,
                              ),
                            ),
                            Text(
                              'out of 100',
                              style: const TextStyle(color: AppTheme.muted, fontSize: 11),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: _result!.gradeColor.withOpacity(0.12),
                            border: Border.all(color: _result!.gradeColor.withOpacity(0.3)),
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: Text(
                            _result!.grade.toUpperCase(),
                            style: TextStyle(
                              color: _result!.gradeColor,
                              fontSize: 12,
                              letterSpacing: 2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ScoreBar(score: _result!.totalScore.toDouble(), color: _result!.gradeColor),

                    const SizedBox(height: 24),
                    const Divider(color: AppTheme.border),
                    const SizedBox(height: 16),

                    // Metrics
                    Row(
                      children: [
                        _MetricTile(
                          label: 'Words',
                          value: '${_result!.wordCount}',
                          sub: _result!.optimalLength ? 'Optimal' : 'Adjust',
                          color: _result!.optimalLength ? AppTheme.green : AppTheme.gold,
                        ),
                        const SizedBox(width: 12),
                        _MetricTile(
                          label: 'Power Words',
                          value: '${_result!.powerWordCount}',
                          sub: _result!.powerWordCount > 0 ? 'Found' : 'None',
                          color: _result!.powerWordCount > 0 ? AppTheme.green : AppTheme.accent,
                        ),
                      ],
                    ),

                    if (_result!.foundPowerWords.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      const SectionLabel('Power words detected'),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: _result!.foundPowerWords.map((word) => InfoChip(
                          label: word,
                          color: AppTheme.green,
                        )).toList(),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Suggestions
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  border: Border.all(color: AppTheme.border),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionLabel('Suggestions'),
                    const SizedBox(height: 16),
                    ..._result!.suggestions.map((s) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('→', style: TextStyle(color: AppTheme.gold, fontSize: 13)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              s,
                              style: const TextStyle(color: AppTheme.muted, fontSize: 13, height: 1.6),
                            ),
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  border: Border.all(color: AppTheme.border),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Column(
                  children: [
                    Text('📰', style: TextStyle(fontSize: 36)),
                    SizedBox(height: 16),
                    Text(
                      'Type your headline above to get an instant score, power word detection, and improvement tips.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppTheme.muted, fontSize: 13, height: 1.6),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  final Color color;

  const _MetricTile({
    required this.label,
    required this.value,
    required this.sub,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface2,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 28,
                fontWeight: FontWeight.w700,
                height: 1,
              ),
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: AppTheme.white, fontSize: 12)),
            Text(sub, style: TextStyle(color: color, fontSize: 10, letterSpacing: 1)),
          ],
        ),
      ),
    );
  }
}
