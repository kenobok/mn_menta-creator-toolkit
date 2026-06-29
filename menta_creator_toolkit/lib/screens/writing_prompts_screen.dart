import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme.dart';
import '../data/prompts.dart';
import '../widgets/common_widgets.dart';

class WritingPromptsScreen extends StatefulWidget {
  const WritingPromptsScreen({super.key});

  @override
  State<WritingPromptsScreen> createState() => _WritingPromptsScreenState();
}

class _WritingPromptsScreenState extends State<WritingPromptsScreen>
    with SingleTickerProviderStateMixin {
  String _selectedCategory = 'All';
  List<Map<String, String>> _filteredPrompts = [];
  Map<String, String>? _currentPrompt;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeIn);
    _filterAndPick();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _filterAndPick() {
    setState(() {
      _filteredPrompts = _selectedCategory == 'All'
          ? List.from(PromptsData.prompts)
          : PromptsData.prompts
              .where((p) => p['category'] == _selectedCategory)
              .toList();
    });
    _pickRandom();
  }

  void _pickRandom() {
    if (_filteredPrompts.isEmpty) return;
    _animController.reset();
    setState(() {
      _currentPrompt = _filteredPrompts[_random.nextInt(_filteredPrompts.length)];
    });
    _animController.forward();
  }

  void _copyPrompt() {
    if (_currentPrompt == null) return;
    Clipboard.setData(ClipboardData(text: _currentPrompt!['prompt']!));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Prompt copied to clipboard'),
        backgroundColor: AppTheme.surface2,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    );
  }

  Color _categoryColor(String cat) {
    switch (cat) {
      case 'Tech': return const Color(0xFF4CAF9A);
      case 'Culture': return const Color(0xFFE05C2A);
      case 'Business': return const Color(0xFFC9A84C);
      case 'Lifestyle': return const Color(0xFF9C6ADE);
      case 'Creator': return const Color(0xFF4CAF7D);
      default: return AppTheme.muted;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Writing Prompts'),
        leading: const BackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionLabel('Filter by category'),
            const SizedBox(height: 12),

            // Category chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: PromptsData.categories.map((cat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: CategoryChip(
                      label: cat,
                      selected: _selectedCategory == cat,
                      onTap: () {
                        setState(() => _selectedCategory = cat);
                        _filterAndPick();
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 28),

            // Prompt card
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnim,
                child: _currentPrompt == null
                    ? const Center(child: Text('No prompts found.'))
                    : Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(28),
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
                                InfoChip(
                                  label: _currentPrompt!['category']!,
                                  color: _categoryColor(_currentPrompt!['category']!),
                                ),
                                const Spacer(),
                                Text(
                                  '${_filteredPrompts.length} PROMPTS',
                                  style: const TextStyle(
                                    color: AppTheme.muted,
                                    fontSize: 9,
                                    letterSpacing: 2,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 28),
                            const Text(
                              '✍️',
                              style: TextStyle(fontSize: 36),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              _currentPrompt!['prompt']!,
                              style: const TextStyle(
                                color: AppTheme.white,
                                fontSize: 20,
                                height: 1.55,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 0.2,
                              ),
                            ),
                            const Spacer(),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: _copyPrompt,
                                    icon: const Icon(Icons.copy, size: 14),
                                    label: const Text('COPY'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppTheme.muted,
                                      side: const BorderSide(color: AppTheme.border),
                                      padding: const EdgeInsets.symmetric(vertical: 14),
                                      textStyle: const TextStyle(fontSize: 11, letterSpacing: 2),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: _pickRandom,
                                    icon: const Icon(Icons.shuffle, size: 14),
                                    label: const Text('NEW PROMPT'),
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 14),
                                      textStyle: const TextStyle(fontSize: 11, letterSpacing: 2),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
