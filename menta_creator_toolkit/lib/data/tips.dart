class TipsData {
  static const List<Map<String, String>> tips = [
    {'title': 'Write first, edit later', 'tip': 'Your first draft is not supposed to be good. Get the ideas out without judgment, then shape them in revision. The blank page is the enemy — imperfect words are not.'},
    {'title': 'Read your work aloud', 'tip': 'If you stumble reading it, your reader will stumble too. Reading aloud reveals awkward phrasing, run-on sentences, and missing rhythm that your eyes will skip over silently.'},
    {'title': 'The one-sentence test', 'tip': 'Can you summarise your article in one clear sentence? If not, your piece probably lacks focus. Every good article can be reduced to: "This is about X, and here\'s why it matters."'},
    {'title': 'Kill your darlings', 'tip': 'Your favourite sentence in the piece — the clever one you\'re proud of — might be the one that doesn\'t belong. If it\'s not serving the story, cut it. No matter how much it hurts.'},
    {'title': 'Specificity beats generality', 'tip': 'Don\'t write "a Lagos street food vendor." Write "Mama Titi, who has sold pepper soup from the same spot on Broad Street for 22 years." Specific details make stories real.'},
    {'title': 'Short sentences are powerful', 'tip': 'Long sentences can carry nuance. But short ones hit harder. Alternate between the two for rhythm. One word paragraphs? Devastating.'},
    {'title': 'Start in the middle of the action', 'tip': 'Don\'t warm up your readers with background. Start where something is already happening. Drop them into the scene, then fill in what they need to know.'},
    {'title': 'The inverted pyramid still works', 'tip': 'Lead with the most important information. Then context. Then background. Readers who leave early still get the point. Journalists have used this structure for a century because it works.'},
    {'title': 'Quotes breathe life into facts', 'tip': 'A statistic tells. A human voice shows. When you can, let your subjects speak in their own words — not paraphrased, but quoted directly. Real voices carry weight.'},
    {'title': 'Research until you\'re uncomfortable', 'tip': 'If your research feels comfortable and quick, you haven\'t done enough. The best stories come from the second and third layers — where fewer journalists have been.'},
    {'title': 'End with a resonant note', 'tip': 'Your last line is the one readers carry away. Don\'t end with a summary of what you said. End with an image, a question, or a sentence that opens the mind rather than closes it.'},
    {'title': 'Headlines are promises', 'tip': 'A headline makes a promise to the reader. Your article must deliver on that promise. Clickbait headlines that mislead readers destroy trust — and trust is your entire currency as a writer.'},
    {'title': 'The BLOT method', 'tip': 'Bottom Line On Top. Lead with your conclusion, then build the case beneath it. This is especially powerful for opinion pieces — let readers know where you\'re going and take them on the journey.'},
    {'title': 'Write for one person', 'tip': 'When you write for everyone, you write for no one. Picture one specific reader. What do they already know? What do they need explained? What will make them laugh or lean forward?'},
    {'title': 'Use active voice by default', 'tip': '"The minister approved the policy" is stronger than "The policy was approved by the minister." Active voice is direct, energetic, and takes ownership. Passive voice hides the actor.'},
    {'title': 'Transitions are invisible glue', 'tip': 'A well-placed transition word or phrase moves readers from one idea to the next without them noticing. Bad transitions make readers feel like they\'ve been teleported.'},
    {'title': 'Your headline should work on its own', 'tip': 'Imagine someone shares only your headline on WhatsApp. Does it carry enough meaning alone? Does it make someone want to know more? Test every headline as if the article doesn\'t exist.'},
    {'title': 'Interviews: listen more than you ask', 'tip': 'Your best questions will come from listening carefully to what your subject just said — not from a prepared list. Follow the thread they give you. The best quotes hide inside unexpected tangents.'},
    {'title': 'Build a swipe file', 'tip': 'Keep a note or folder of headlines, leads, and stories you admire. Not to copy — but to study. Analyse why each one works. Your instincts will improve by absorbing great writing.'},
    {'title': 'Structure is invisible architecture', 'tip': 'Good structure means readers don\'t notice the structure at all — they just feel like the piece flows naturally. If readers feel confused, the structure has failed, not the ideas.'},
    {'title': 'Avoid jargon unless it\'s necessary', 'tip': 'Every jargon word you use is a small gate you\'re making your reader push through. Ask: is this word the clearest way to say this, or is it the lazy way? Clarity is respect for your reader.'},
    {'title': 'Write consistently, not perfectly', 'tip': 'A 500-word piece published today is worth more than a perfect 2,000-word piece that never leaves your drafts folder. Consistency builds portfolio, audience, and skill faster than perfectionism ever will.'},
    {'title': 'Context is a gift', 'tip': 'Never assume your reader knows what you know. You\'ve spent days in your subject — they\'re arriving fresh. Give them the context they need, but don\'t over-explain. One sentence of background can change everything.'},
    {'title': 'Know your angle before you write', 'tip': 'Many topics have been covered. Your angle — your specific point of entry — is what makes your version worth reading. Ask: what do I know, see, or believe about this that others don\'t?'},
    {'title': 'The power of the scene-setter', 'tip': 'Open with a vivid scene. Put the reader somewhere physical. Let them smell, hear, and see the environment. A strong scene-setter creates immediate emotional investment.'},
    {'title': 'Cut 10% of every draft', 'tip': 'Take your finished draft. Cut 10% of the words. No exceptions. You will find redundancies, filler phrases, and overly long constructions you didn\'t notice before. The piece will be stronger.'},
    {'title': 'Attributions matter', 'tip': 'Who said what? Always attribute quotes and data clearly. Readers need to know where information comes from to trust it — and you need to protect yourself legally and professionally.'},
    {'title': 'Write the lede last', 'tip': 'Often the best opening line is hiding in your conclusion, or in a quote buried in paragraph six. Write the full draft first, then find the real beginning.'},
    {'title': 'The second paragraph is dangerous', 'tip': 'Readers who survive your opening often bail in the second paragraph if it doesn\'t deliver momentum. Give your second paragraph as much attention as your first. Keep the pull going.'},
    {'title': 'Simplicity is a skill', 'tip': 'Explaining a complex topic simply is one of the hardest things a writer can do. It requires full mastery of the subject. If you can\'t explain it simply, you probably don\'t understand it well enough yet.'},
  ];

  static Map<String, String> getTipForDate(DateTime date) {
    final dayOfYear = date.difference(DateTime(date.year, 1, 1)).inDays;
    return tips[dayOfYear % tips.length];
  }
}
