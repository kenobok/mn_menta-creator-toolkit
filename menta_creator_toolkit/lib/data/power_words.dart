class PowerWordsData {
  static const List<String> emotional = [
    'amazing', 'astonishing', 'breathtaking', 'captivating', 'compelling',
    'devastating', 'dramatic', 'eye-opening', 'extraordinary', 'fierce',
    'gripping', 'heartbreaking', 'heartwarming', 'horrifying', 'inspiring',
    'jaw-dropping', 'life-changing', 'mind-blowing', 'moving', 'outrageous',
    'overwhelming', 'powerful', 'riveting', 'shocking', 'stunning',
    'surprising', 'terrifying', 'touching', 'tragic', 'transformative',
    'unbelievable', 'unexpected', 'unforgettable', 'urgent', 'vital',
  ];

  static const List<String> curiosity = [
    'secret', 'hidden', 'unknown', 'revealed', 'exposed', 'truth',
    'behind', 'inside', 'untold', 'confession', 'surprising', 'mystery',
    'strange', 'bizarre', 'unusual', 'rare', 'little-known', 'exclusive',
    'discover', 'uncover', 'finally', 'breakthrough', 'new', 'real',
  ];

  static const List<String> action = [
    'how', 'why', 'what', 'who', 'when', 'stop', 'start', 'build',
    'create', 'grow', 'boost', 'launch', 'transform', 'master', 'learn',
    'get', 'make', 'take', 'find', 'fix', 'avoid', 'beat', 'win',
    'earn', 'save', 'change', 'improve', 'increase', 'maximize',
  ];

  static const List<String> credibility = [
    'expert', 'proven', 'research', 'study', 'according', 'data', 'facts',
    'evidence', 'official', 'confirmed', 'analysis', 'report', 'survey',
    'scientists', 'journalists', 'revealed', 'statistics', 'numbers',
  ];

  static const List<String> urgency = [
    'now', 'today', 'immediately', 'urgent', 'breaking', 'latest', 'new',
    'just', 'finally', 'alert', 'warning', 'before', 'deadline', 'last',
    'critical', 'important', 'essential', 'must', 'need', 'stop',
  ];

  static const List<String> negative = [
    'never', 'stop', 'avoid', 'don\'t', 'worst', 'mistake', 'wrong',
    'fail', 'danger', 'warning', 'lies', 'scam', 'threat', 'risk',
    'problem', 'crisis', 'disaster', 'terrible', 'horrible',
  ];

  // Words that weaken headlines
  static const List<String> weakWords = [
    'very', 'really', 'quite', 'just', 'a bit', 'somewhat', 'rather',
    'nice', 'good', 'interesting', 'things', 'stuff', 'get', 'got',
    'utilize', 'leverage', 'synergy', 'going forward', 'at the end of the day',
  ];

  // Clickbait indicators (negatively scored)
  static const List<String> clickbaitWords = [
    'you won\'t believe', 'mind-blowing', 'will blow your mind',
    'this is why', 'this is what', 'here\'s what', 'here\'s why',
    'number will shock', 'what happened next',
  ];
}
