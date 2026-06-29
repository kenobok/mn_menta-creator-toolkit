import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';

class PromptsScreen extends StatefulWidget {
  const PromptsScreen({super.key});
  @override
  State<PromptsScreen> createState() => _PromptsScreenState();
}

class _PromptsScreenState extends State<PromptsScreen> with SingleTickerProviderStateMixin {
  final _rng = Random();
  Map<String, String> _current = kPrompts[0];
  String _filter = 'All';
  late AnimationController _anim;
  late Animation<double> _fadeAnim;

  final _categories = ['All', 'Tech', 'Culture', 'Business', 'Lifestyle', 'Opinion', 'Feature', 'Creative'];

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _fadeAnim = CurvedAnimation(parent: _anim, curve: Curves.easeInOut);
    _pickRandom();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  void _pickRandom() {
    final pool = _filter == 'All' ? kPrompts : kPrompts.where((p) => p['category'] == _filter).toList();
    if (pool.isEmpty) return;
    _anim.reverse().then((_) {
      setState(() => _current = pool[_rng.nextInt(pool.length)]);
      _anim.forward();
    });
  }

  void _copy() {
    Clipboard.setData(ClipboardData(text: _current['prompt']!));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Prompt copied!', style: TextStyle(color: AppColors.bg)),
        backgroundColor: AppColors.gold,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    );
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
        title: const Text('Writing Prompts'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.border),
        ),
      ),
      body: Column(
        children: [
          // Category filter chips
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: _categories.map((cat) {
                  final selected = _filter == cat;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _filter = cat);
                      _pickRandom();
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.gold : Colors.transparent,
                        borderRadius: BorderRadius.circular(2),
                        border: Border.all(color: selected ? AppColors.gold : AppColors.border),
                      ),
                      child: Text(
                        cat,
                        style: TextStyle(
                          color: selected ? AppColors.bg : AppColors.muted,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Prompt card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: Container(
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
                            // Category tag
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.goldDim,
                                borderRadius: BorderRadius.circular(2),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Text(
                                _current['category']!.toUpperCase(),
                                style: const TextStyle(color: AppColors.gold, fontSize: 11, letterSpacing: 2, fontWeight: FontWeight.w500),
                              ),
                            ),
                            const SizedBox(height: 28),
                            const Text('"', style: TextStyle(color: AppColors.gold, fontSize: 56, height: 0.8)),
                            const SizedBox(height: 8),
                            Text(
                              _current['prompt']!,
                              style: const TextStyle(color: AppColors.white, fontSize: 20, height: 1.6, fontWeight: FontWeight.w300),
                            ),
                            const Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  '${kPrompts.length} prompts available',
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
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _copy,
                          icon: const Icon(Icons.copy, size: 16, color: AppColors.muted),
                          label: const Text('Copy', style: TextStyle(color: AppColors.muted, letterSpacing: 1)),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.border),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: _pickRandom,
                          icon: const Icon(Icons.shuffle, size: 16),
                          label: const Text('NEW PROMPT', style: TextStyle(letterSpacing: 1.5, fontSize: 13)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gold,
                            foregroundColor: AppColors.bg,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                      ),
                    ],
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
