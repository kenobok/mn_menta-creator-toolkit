import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';

class GlossaryScreen extends StatefulWidget {
  const GlossaryScreen({super.key});
  @override
  State<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends State<GlossaryScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  List<Map<String, String>> get _filtered {
    if (_query.isEmpty) return kGlossary;
    final q = _query.toLowerCase();
    return kGlossary.where((e) =>
      e['term']!.toLowerCase().contains(q) ||
      e['definition']!.toLowerCase().contains(q)
    ).toList();
  }

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(() => setState(() => _query = _searchCtrl.text));
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filtered;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Media Glossary'),
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Container(height: 1, color: AppColors.border)),
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchCtrl,
              style: const TextStyle(color: AppColors.white, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Search ${kGlossary.length} journalism & media terms...',
                prefixIcon: const Icon(Icons.search, color: AppColors.muted, size: 20),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: AppColors.muted, size: 18),
                        onPressed: () { _searchCtrl.clear(); setState(() => _query = ''); },
                      )
                    : null,
              ),
            ),
          ),

          // Results count
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              _query.isEmpty
                  ? '${kGlossary.length} terms  •  A–Z'
                  : '${results.length} result${results.length == 1 ? '' : 's'} for "$_query"',
              style: const TextStyle(color: AppColors.muted, fontSize: 12, letterSpacing: 0.5),
            ),
          ),

          // List
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('📖', style: TextStyle(fontSize: 48)),
                        const SizedBox(height: 16),
                        Text('No results for "$_query"', style: const TextStyle(color: AppColors.muted, fontSize: 14)),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, i) {
                      final item = results[i];
                      // Show alphabet divider
                      final showDivider = _query.isEmpty &&
                          (i == 0 || results[i - 1]['term']![0].toUpperCase() != item['term']![0].toUpperCase());

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (showDivider)
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                              color: AppColors.surface2,
                              child: Text(
                                item['term']![0].toUpperCase(),
                                style: const TextStyle(color: AppColors.gold, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 2),
                              ),
                            ),
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              border: Border(bottom: BorderSide(color: AppColors.border.withOpacity(0.5))),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _HighlightText(
                                  text: item['term']!,
                                  query: _query,
                                  baseStyle: const TextStyle(color: AppColors.white, fontSize: 15, fontWeight: FontWeight.w500, letterSpacing: 0.3),
                                  highlightStyle: const TextStyle(color: AppColors.gold, fontSize: 15, fontWeight: FontWeight.w500, backgroundColor: Color(0x26C9A84C)),
                                ),
                                const SizedBox(height: 8),
                                _HighlightText(
                                  text: item['definition']!,
                                  query: _query,
                                  baseStyle: const TextStyle(color: AppColors.muted, fontSize: 13, height: 1.6),
                                  highlightStyle: const TextStyle(color: AppColors.white, fontSize: 13, height: 1.6, backgroundColor: Color(0x26C9A84C)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _HighlightText extends StatelessWidget {
  final String text;
  final String query;
  final TextStyle baseStyle;
  final TextStyle highlightStyle;

  const _HighlightText({
    required this.text,
    required this.query,
    required this.baseStyle,
    required this.highlightStyle,
  });

  @override
  Widget build(BuildContext context) {
    if (query.isEmpty) return Text(text, style: baseStyle);

    final spans = <TextSpan>[];
    final lower = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    int start = 0;

    while (true) {
      final idx = lower.indexOf(lowerQuery, start);
      if (idx == -1) {
        spans.add(TextSpan(text: text.substring(start), style: baseStyle));
        break;
      }
      if (idx > start) spans.add(TextSpan(text: text.substring(start, idx), style: baseStyle));
      spans.add(TextSpan(text: text.substring(idx, idx + query.length), style: highlightStyle));
      start = idx + query.length;
    }

    return RichText(text: TextSpan(children: spans));
  }
}
