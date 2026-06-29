import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';

class TipsScreen extends StatefulWidget {
  const TipsScreen({super.key});
  @override
  State<TipsScreen> createState() => _TipsScreenState();
}

class _TipsScreenState extends State<TipsScreen> {
  late int _todayIndex;
  int _viewed = 0;

  @override
  void initState() {
    super.initState();
    final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year)).inDays;
    _todayIndex = dayOfYear % kTips.length;
    _viewed = _todayIndex;
  }

  void _prev() {
    if (_viewed > 0) setState(() => _viewed--);
  }

  void _next() {
    if (_viewed < kTips.length - 1) setState(() => _viewed++);
  }

  @override
  Widget build(BuildContext context) {
    final tip = kTips[_viewed];
    final isToday = _viewed == _todayIndex;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Daily Tip'),
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Container(height: 1, color: AppColors.border)),
      ),
      body: Column(
        children: [
          // Today's tip badge
          Container(
            width: double.infinity,
            color: AppColors.surface,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: isToday ? AppColors.goldDim : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                    border: Border.all(color: isToday ? AppColors.gold : AppColors.border),
                  ),
                  child: Text(
                    isToday ? '⭐  TODAY\'S TIP' : 'TIP ${_viewed + 1} OF ${kTips.length}',
                    style: TextStyle(
                      color: isToday ? AppColors.gold : AppColors.muted,
                      fontSize: 11,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Spacer(),
                if (!isToday)
                  TextButton(
                    onPressed: () => setState(() => _viewed = _todayIndex),
                    child: const Text('Jump to today', style: TextStyle(color: AppColors.gold, fontSize: 12)),
                  ),
              ],
            ),
          ),

          // Tip card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
                      child: Container(
                        key: ValueKey(_viewed),
                        width: double.infinity,
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 40,
                              height: 2,
                              decoration: BoxDecoration(
                                color: AppColors.gold,
                                borderRadius: BorderRadius.circular(1),
                              ),
                            ),
                            const SizedBox(height: 24),
                            const Text('💡', style: TextStyle(fontSize: 40)),
                            const SizedBox(height: 20),
                            Text(
                              tip['title']!,
                              style: const TextStyle(
                                color: AppColors.gold,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              tip['tip']!,
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 16,
                                height: 1.75,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            const Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  'Tip ${_viewed + 1} of ${kTips.length}',
                                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Navigation
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _viewed > 0 ? _prev : null,
                          icon: const Icon(Icons.arrow_back, size: 16),
                          label: const Text('PREV', style: TextStyle(letterSpacing: 1.5)),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: _viewed > 0 ? AppColors.border : AppColors.border.withOpacity(0.3)),
                            foregroundColor: _viewed > 0 ? AppColors.muted : AppColors.border,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _viewed < kTips.length - 1 ? _next : null,
                          icon: const Icon(Icons.arrow_forward, size: 16),
                          label: const Text('NEXT TIP', style: TextStyle(letterSpacing: 1.5)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _viewed < kTips.length - 1 ? AppColors.gold : AppColors.surface,
                            foregroundColor: _viewed < kTips.length - 1 ? AppColors.bg : AppColors.muted,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Progress dots
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 4,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: LinearProgressIndicator(
                        value: (_viewed + 1) / kTips.length,
                        backgroundColor: AppColors.surface2,
                        color: AppColors.gold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${((_viewed + 1) / kTips.length * 100).toStringAsFixed(0)}% of tips read',
                    style: const TextStyle(color: AppColors.muted, fontSize: 11),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
