import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'prompts_screen.dart';
import 'headline_screen.dart';
import 'word_counter_screen.dart';
import 'calendar_screen.dart';
import 'glossary_screen.dart';
import 'tips_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tools = [
      _Tool(
        icon: '✍️',
        title: 'Writing\nPrompts',
        subtitle: 'Story & article ideas',
        color: AppColors.gold,
        screen: const PromptsScreen(),
      ),
      _Tool(
        icon: '📰',
        title: 'Headline\nScorer',
        subtitle: 'Rate your headlines',
        color: const Color(0xFF4CAF7D),
        screen: const HeadlineScreen(),
      ),
      _Tool(
        icon: '📊',
        title: 'Word\nCounter',
        subtitle: 'Words & read time',
        color: const Color(0xFF5B9BD5),
        screen: const WordCounterScreen(),
      ),
      _Tool(
        icon: '🗓️',
        title: 'Content\nCalendar',
        subtitle: '30-day planner',
        color: AppColors.accent,
        screen: const CalendarScreen(),
      ),
      _Tool(
        icon: '📖',
        title: 'Media\nGlossary',
        subtitle: 'Journalism dictionary',
        color: const Color(0xFFAB7FD4),
        screen: const GlossaryScreen(),
      ),
      _Tool(
        icon: '💡',
        title: 'Daily\nTip',
        subtitle: 'Writing wisdom',
        color: const Color(0xFFE8C96E),
        screen: const TipsScreen(),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 15, 24, 15),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(bottom: BorderSide(color: AppColors.border)),
              ),
              child: const Text(
                'Offline toolkit for writers & content creators',
                style: TextStyle(color: AppColors.muted, fontSize: 13),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: GridView.builder(
                  itemCount: tools.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.92,
                  ),
                  itemBuilder: (context, i) => _ToolCard(tool: tools[i]),
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: const Text(
                'Menta Netmedia Limited',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 11,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tool {
  final String icon, title, subtitle;
  final Color color;
  final Widget screen;
  const _Tool({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.screen,
  });
}

class _ToolCard extends StatelessWidget {
  final _Tool tool;
  const _ToolCard({required this.tool});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => tool.screen),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.border),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 2,
              decoration: BoxDecoration(
                color: tool.color,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
            const SizedBox(height: 20),
            Text(tool.icon, style: const TextStyle(fontSize: 36)),
            const Spacer(),
            Text(
              tool.title,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              tool.subtitle,
              style: const TextStyle(
                color: AppColors.muted,
                height: 0,
                fontSize: 10,
              ),
            ),
            const SizedBox(height: 7),
          ],
        ),
      ),
    );
  }
}
