import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});
  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _startDate;
  Map<String, String> _entries = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _startDate = DateTime.now();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('calendar_entries');
    if (raw != null) {
      setState(() => _entries = Map<String, String>.from(jsonDecode(raw)));
    }
    setState(() => _loading = false);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('calendar_entries', jsonEncode(_entries));
  }

  String _key(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  void _openDay(DateTime date) {
    final key = _key(date);
    final existing = _entries[key] ?? '';
    final ctrl = TextEditingController(text: existing);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        side: BorderSide(color: AppColors.border),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(width: 3, height: 20, color: AppColors.gold),
                  const SizedBox(width: 12),
                  Text(
                    _formatDate(date),
                    style: const TextStyle(color: AppColors.white, fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const Spacer(),
                  if (existing.isNotEmpty)
                    TextButton(
                      onPressed: () {
                        setState(() => _entries.remove(key));
                        _save();
                        Navigator.pop(ctx);
                      },
                      child: const Text('DELETE', style: TextStyle(color: AppColors.accent, fontSize: 12, letterSpacing: 1)),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: ctrl,
                maxLines: 4,
                autofocus: true,
                style: const TextStyle(color: AppColors.white, fontSize: 14, height: 1.6),
                decoration: const InputDecoration(
                  hintText: 'What are you publishing today? Add topic, format, platform...',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        final val = ctrl.text.trim();
                        if (val.isEmpty) {
                          setState(() => _entries.remove(key));
                        } else {
                          setState(() => _entries[key] = val);
                        }
                        _save();
                        Navigator.pop(ctx);
                      },
                      child: const Text('SAVE', style: TextStyle(letterSpacing: 2)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.border),
                      foregroundColor: AppColors.muted,
                      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                    child: const Text('CANCEL'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime d) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${days[d.weekday - 1]}, ${months[d.month - 1]} ${d.day}';
  }

  String _shortDate(DateTime d) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[d.month - 1]} ${d.day}';
  }

  @override
  Widget build(BuildContext context) {
    final scheduled = _entries.length;
    final days = List.generate(30, (i) => _startDate.add(Duration(days: i)));

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Content Calendar'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.goldDim,
                  borderRadius: BorderRadius.circular(2),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  '$scheduled scheduled',
                  style: const TextStyle(color: AppColors.gold, fontSize: 11, letterSpacing: 1),
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Container(height: 1, color: AppColors.border)),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: AppColors.gold))
          : Column(
              children: [
                // Header strip
                Container(
                  width: double.infinity,
                  color: AppColors.surface,
                  padding: const EdgeInsets.all(16),
                  child: const Text(
                    'Tap any day to plan your content. Everything is saved offline on your device.',
                    style: TextStyle(color: AppColors.muted, fontSize: 12, height: 1.5),
                  ),
                ),
                // Day list
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: 30,
                    separatorBuilder: (_, __) => const SizedBox(height: 0),
                    itemBuilder: (context, i) {
                      final date = days[i];
                      final key = _key(date);
                      final entry = _entries[key];
                      final isToday = _key(date) == _key(DateTime.now());
                      final hasEntry = entry != null;

                      return InkWell(
                        onTap: () => _openDay(date),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                          decoration: BoxDecoration(
                            border: Border(bottom: BorderSide(color: AppColors.border.withOpacity(0.5))),
                            color: isToday ? AppColors.goldDim : Colors.transparent,
                          ),
                          child: Row(
                            children: [
                              // Day indicator
                              SizedBox(
                                width: 56,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _shortDate(date),
                                      style: TextStyle(
                                        color: isToday ? AppColors.gold : AppColors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][date.weekday - 1],
                                      style: const TextStyle(color: AppColors.muted, fontSize: 11),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              // Status line
                              Container(
                                width: 2,
                                height: 36,
                                color: hasEntry ? AppColors.gold : AppColors.border,
                              ),
                              const SizedBox(width: 16),
                              // Content or placeholder
                              Expanded(
                                child: hasEntry
                                    ? Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            entry!,
                                            style: const TextStyle(color: AppColors.white, fontSize: 13, height: 1.4),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      )
                                    : Text(
                                        isToday ? 'Plan today\'s content →' : 'Tap to add content...',
                                        style: TextStyle(
                                          color: isToday ? AppColors.gold.withOpacity(0.7) : AppColors.muted.withOpacity(0.4),
                                          fontSize: 13,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                              ),
                              Icon(
                                hasEntry ? Icons.edit_outlined : Icons.add,
                                size: 16,
                                color: hasEntry ? AppColors.gold : AppColors.border,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
