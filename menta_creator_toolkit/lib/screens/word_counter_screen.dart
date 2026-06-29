import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

class WordCounterScreen extends StatefulWidget {
  const WordCounterScreen({super.key});
  @override
  State<WordCounterScreen> createState() => _WordCounterScreenState();
}

class _WordCounterScreenState extends State<WordCounterScreen> {
  final _controller = TextEditingController();

  int get _words {
    final t = _controller.text.trim();
    if (t.isEmpty) return 0;
    return t.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
  }

  int get _chars => _controller.text.length;
  int get _charsNoSpaces => _controller.text.replaceAll(' ', '').length;
  int get _sentences {
    final t = _controller.text.trim();
    if (t.isEmpty) return 0;
    return RegExp(r'[.!?]+').allMatches(t).length;
  }
  int get _paragraphs {
    final t = _controller.text.trim();
    if (t.isEmpty) return 0;
    return t.split(RegExp(r'\n\s*\n')).where((p) => p.trim().isNotEmpty).length;
  }

  String get _readTime {
    final mins = _words / 200;
    if (mins < 1) return '< 1 min';
    if (mins < 60) return '${mins.ceil()} min read';
    return '${(mins / 60).toStringAsFixed(1)} hr read';
  }

  String get _formatType {
    if (_words == 0) return '—';
    if (_words < 100) return 'Social Post / Caption';
    if (_words < 300) return 'Short Blog Post';
    if (_words < 600) return 'News Brief';
    if (_words < 1200) return 'Standard Article';
    if (_words < 2500) return 'Long-form Feature';
    return 'Investigation / Essay';
  }

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _statBox(String label, String value, {Color? color}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(color: color ?? AppColors.gold, fontSize: 28, fontWeight: FontWeight.w200)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 11, letterSpacing: 1), textAlign: TextAlign.center),
          ],
        ),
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
        title: const Text('Word Counter'),
        actions: [
          if (_controller.text.isNotEmpty)
            TextButton(
              onPressed: () { _controller.clear(); setState(() {}); },
              child: const Text('CLEAR', style: TextStyle(color: AppColors.muted, fontSize: 12, letterSpacing: 1)),
            ),
        ],
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Container(height: 1, color: AppColors.border)),
      ),
      body: Column(
        children: [
          // Stats bar
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    _statBox('WORDS', '$_words'),
                    const SizedBox(width: 10),
                    _statBox('READ TIME', _readTime, color: const Color(0xFF5B9BD5)),
                    const SizedBox(width: 10),
                    _statBox('CHARACTERS', '$_chars', color: const Color(0xFF4CAF7D)),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _statBox('SENTENCES', '$_sentences', color: AppColors.accent),
                    const SizedBox(width: 10),
                    _statBox('PARAGRAPHS', '$_paragraphs', color: const Color(0xFFAB7FD4)),
                    const SizedBox(width: 10),
                    _statBox('NO SPACES', '$_charsNoSpaces', color: AppColors.muted),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.goldDim,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      const Text('FORMAT TYPE  ', style: TextStyle(color: AppColors.muted, fontSize: 12, letterSpacing: 1)),
                      Text(_formatType, style: const TextStyle(color: AppColors.gold, fontSize: 12, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Text input
          Expanded(
            child: TextField(
              controller: _controller,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              style: const TextStyle(color: AppColors.white, fontSize: 15, height: 1.7),
              decoration: const InputDecoration(
                hintText: 'Paste or type your article here...',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.all(20),
                fillColor: AppColors.bg,
              ),
            ),
          ),

          // Paste button
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: OutlinedButton.icon(
              onPressed: () async {
                final data = await Clipboard.getData('text/plain');
                if (data?.text != null) {
                  _controller.text = data!.text!;
                  setState(() {});
                }
              },
              icon: const Icon(Icons.paste, size: 16, color: AppColors.muted),
              label: const Text('PASTE FROM CLIPBOARD', style: TextStyle(color: AppColors.muted, letterSpacing: 1, fontSize: 12)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.border),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
