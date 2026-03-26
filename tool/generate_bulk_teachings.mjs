import fs from 'node:fs';
import path from 'node:path';

const root = process.cwd();
const referencesDir = path.join(root, 'supabase', 'content', 'references');
const rawDir = path.join(root, 'supabase', 'content', 'raw');

const readReference = (name) =>
  fs.readFileSync(path.join(referencesDir, name), 'utf8').replace(/^\uFEFF/, '');

const writeRaw = (name, data) => {
  fs.writeFileSync(path.join(rawDir, name), `${JSON.stringify(data, null, 2)}\n`);
};

const slugify = (value) =>
  value
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .replace(/-{2,}/g, '-');

const cleanWhitespace = (value) =>
  value
    .replace(/\r/g, '')
    .replace(/[ \t]+/g, ' ')
    .replace(/\s+([,.;:!?])/g, '$1')
    .replace(/\(\s+/g, '(')
    .replace(/\s+\)/g, ')')
    .replace(/\s+/g, ' ')
    .trim();

const titleCase = (value) =>
  value
    .split(/\s+/)
    .filter(Boolean)
    .map((word) => word.charAt(0).toUpperCase() + word.slice(1))
    .join(' ');

const hashString = (value) => {
  let hash = 0;
  for (let index = 0; index < value.length; index += 1) {
    hash = (hash * 31 + value.charCodeAt(index)) >>> 0;
  }
  return hash;
};

const pick = (items, seed) => items[seed % items.length];

const unique = (items) => [...new Set(items)];

const COMMON_PREFIXES = [
  /^The Master said,?\s*/i,
  /^Master said,?\s*/i,
  /^The philosopher [A-Za-z' -]+ said,?\s*/i,
  /^Philosopher [A-Za-z' -]+ said,?\s*/i,
  /^Confucius replied,?\s*/i,
  /^Confucius said,?\s*/i,
  /^Tsze-[A-Za-z' -]+ said,?\s*/i,
  /^The Tao /i,
];

const STOP_WORDS = new Set([
  'a',
  'an',
  'and',
  'are',
  'as',
  'at',
  'be',
  'by',
  'for',
  'from',
  'he',
  'her',
  'his',
  'i',
  'if',
  'in',
  'is',
  'it',
  'its',
  'may',
  'my',
  'not',
  'of',
  'on',
  'or',
  'our',
  'that',
  'the',
  'their',
  'them',
  'there',
  'they',
  'this',
  'to',
  'we',
  'what',
  'when',
  'who',
  'with',
  'without',
  'you',
  'your',
]);

const PRACTICE_PROMPTS = {
  breathe: [
    'Take 5 slow breaths and lengthen the exhale.',
    'Breathe in for 4 and out for 6, five times.',
    'Put one hand on your chest and take 5 slower breaths.',
  ],
  pause: [
    'Stop for one quiet minute before you do the next thing.',
    'Pause for 60 seconds and do not solve anything yet.',
    'Let yourself be still for one minute before responding.',
  ],
  soften: [
    'Relax your jaw and soften the muscles around your eyes.',
    'Let your shoulders drop and loosen your hands.',
    'Soften your face and make the next move with less force.',
  ],
  observe: [
    'Notice three things you are feeling without fixing any of them.',
    'Watch one thought come and go without following it.',
    'Name what is happening in you in one honest sentence.',
  ],
  unclench: [
    'Unclench your hands and lengthen one slow exhale.',
    'Release your grip somewhere in the body and breathe once.',
    'Drop your shoulders and let the belly loosen for two breaths.',
  ],
  simplify: [
    'Pick one small thing and give it your full attention for two minutes.',
    'Choose the next plain step and ignore the rest for one minute.',
    'Remove one unnecessary thing from the next ten minutes.',
  ],
};

const INTERPRETATIONS = {
  presence: [
    'This brings you back to what is here before the mind runs ahead.',
    'The relief here comes from returning to the present moment, not outrunning it.',
    'Part of the steadiness in this passage is simple attention to what is already here.',
  ],
  surrender: [
    'You may not need tighter control right now. A little yielding could help more.',
    'This points away from forcing and toward a cleaner kind of letting go.',
    'The grip may be adding strain. Softening it could create room.',
  ],
  stillness: [
    'Not every moment needs more movement. Some clarity comes when you stop stirring.',
    'The teaching leans toward quiet over interference.',
    'Stillness here is not passivity. It is making space for things to settle.',
  ],
  action: [
    'This is a push toward plain action instead of circling the problem.',
    'The point is not to wait for perfect clarity before moving honestly.',
    'A grounded next step matters more here than a bigger theory.',
  ],
  trust: [
    'You do not have to manufacture the whole path at once. Trust the next honest step.',
    'This loosens the need to control every outcome before moving.',
    'There is a steadier pace here than panic usually allows.',
  ],
  impermanence: [
    'Remembering that things change can shrink the panic around this moment.',
    'This passage makes room for change instead of pretending anything can be held forever.',
    'Part of the wisdom here is seeing that this moment will not stay exactly as it is.',
  ],
  identity: [
    'The grip on self-image may be making this heavier than it needs to be.',
    'This points at the burden of protecting a fixed self.',
    'Some strain here comes from clinging to a story about who you must be.',
  ],
  paradox: [
    'This does not offer a neat formula. It loosens the habit of forcing one-sided answers.',
    'The wisdom here is roomy enough to hold tension without rushing it closed.',
    'This passage invites you to live the tension instead of flattening it.',
  ],
  discipline: [
    'This points to steady practice over mood. Small honest actions matter.',
    'The teaching is more about consistency than intensity.',
    'It asks for steadiness, not a dramatic surge of effort.',
  ],
  compassion: [
    'This loosens the reflex to harden. Softness may interrupt harm better than force.',
    'There is firmness here, but it is not cruel.',
    'The passage points toward care without sentimentality.',
  ],
  fear: [
    'Fear narrows the field. This asks for steadiness before reaction.',
    'The warning here is against letting fear decide everything.',
    'The teaching makes room for courage by shrinking panic back to size.',
  ],
  grief: [
    'Loss is real, but arguing with reality adds a second wound.',
    'This passage meets pain without pretending it can be skipped.',
    'The teaching does not erase sorrow. It helps you carry it more cleanly.',
  ],
  clarity: [
    'You may need cleaner seeing before you need a bigger answer.',
    'Part of the relief here is simple honesty about what is true.',
    'Clarity often comes from dropping confusion, not adding more thought.',
  ],
  balance: [
    'This is a reminder to come back to proportion. Extremes are making it harder.',
    'The steadiness in this passage comes from keeping to a truer middle.',
    'Balance here looks less like compromise and more like good measure.',
  ],
  simplicity: [
    'The answer may be simpler than the mind wants it to be.',
    'This trims away what is unnecessary so the next move can be cleaner.',
    'There is relief in making less of this than panic would.',
  ],
};

const REFLECTIONS = {
  presence: [
    'What is actually here right now, before the story about it?',
    'What changes when you come back to this moment instead of the next one?',
    'What are you missing because your attention keeps running ahead?',
  ],
  surrender: [
    'What are you trying too hard to control right now?',
    'Where would less force make more sense than more force?',
    'What could you loosen without giving up what matters?',
  ],
  stillness: [
    'What changes if you stop stirring this for a minute?',
    'What becomes clearer when you do nothing with this briefly?',
    'Where would quiet help more than one more attempt to solve it?',
  ],
  action: [
    'What is the next plain action instead of the whole plan?',
    'What small move would be more honest than waiting longer?',
    'Where do you need action more than rumination?',
  ],
  trust: [
    'Where could trust replace a little of the gripping?',
    'What would a steadier pace look like here?',
    'What if the next step is enough for today?',
  ],
  impermanence: [
    'What are you treating as permanent that is already changing?',
    'How would this feel if you remembered it will move and shift?',
    'What loosens when you stop expecting this moment to stay fixed?',
  ],
  identity: [
    'What part of this is pride, image, or self-protection?',
    'Who are you trying to prove yourself to here?',
    'What gets lighter when you stop defending a role?',
  ],
  paradox: [
    'What if both sides of this hold some truth?',
    'Where are you forcing a simple answer onto a layered situation?',
    'What tension could you allow instead of resolving too quickly?',
  ],
  discipline: [
    'What small act of steadiness would help more than another burst of intention?',
    'Where do you need practice more than preference?',
    'What repeated habit is shaping this more than you admit?',
  ],
  compassion: [
    'Where would kindness interrupt harm better than force?',
    'What would soften here without becoming weak?',
    'Who needs less hardness from you right now, including you?',
  ],
  fear: [
    'What would you do if you were five percent less afraid?',
    'What danger are you enlarging in your mind right now?',
    'What steadies you enough to act without obeying fear?',
  ],
  grief: [
    'What hurts more because you keep arguing with what has already happened?',
    'Where do you need gentleness instead of self-pressure?',
    'What part of this loss needs to be acknowledged plainly?',
  ],
  clarity: [
    'What gets clearer when you stop rushing to conclude?',
    'Where are you pretending to know more than you do?',
    'What truth have you been avoiding because it is inconvenient?',
  ],
  balance: [
    'Where are you leaning into an extreme that is making this harder?',
    'What would better proportion look like today?',
    'What would enough look like here instead of more?',
  ],
  simplicity: [
    'What could be made simpler today?',
    'What are you carrying that does not need to be carried right now?',
    'Where are you making this heavier than it needs to be?',
  ],
};

const KEYWORD_RULES = [
  { patterns: [/\banger\b/i, /\bhatred\b/i, /\brobbed\b/i, /\bbeat me\b/i, /\bquarrel/i], themes: ['compassion', 'fear'], moods: ['angry', 'tense'], tones: ['direct', 'grounding'], practice: 'soften' },
  { patterns: [/\bdeath\b/i, /\bold age\b/i, /\bmourn/i, /\bfuneral/i, /\bgrief/i], themes: ['impermanence', 'grief'], moods: ['grieving', 'tired'], tones: ['gentle', 'grounding'], practice: 'breathe' },
  { patterns: [/\bdesire\b/i, /\blust\b/i, /\bpleasure\b/i, /\bvanity\b/i, /\bcraving\b/i, /\bthirst\b/i], themes: ['discipline', 'simplicity'], moods: ['restless', 'tense'], tones: ['direct', 'challenging'], practice: 'simplify' },
  { patterns: [/\blearn/i, /\bknowledge\b/i, /\btruth\b/i, /\bwise\b/i, /\bteacher\b/i, /\bunderstand\b/i, /\bdoubt\b/i], themes: ['clarity', 'discipline'], moods: ['searching', 'confused'], tones: ['practical', 'direct'], practice: 'observe' },
  { patterns: [/\bstill\b/i, /\bquiet\b/i, /\bsilence\b/i, /\bempty\b/i, /\bvalley\b/i, /\bcalm\b/i], themes: ['stillness', 'presence'], moods: ['restless', 'overwhelmed'], tones: ['spacious', 'grounding'], practice: 'pause' },
  { patterns: [/\bsoft\b/i, /\bwater\b/i, /\byield\b/i, /\blove\b/i, /\bgentle\b/i], themes: ['surrender', 'compassion'], moods: ['tense', 'angry'], tones: ['gentle', 'poetic'], practice: 'soften' },
  { patterns: [/\bdo\b/i, /\bact\b/i, /\bwork\b/i, /\bgovernment\b/i, /\brule\b/i, /\badvance\b/i], themes: ['action', 'discipline'], moods: ['stuck', 'searching'], tones: ['practical', 'direct'], practice: 'simplify' },
  { patterns: [/\bfear\b/i, /\bdanger\b/i, /\bperil\b/i, /\bpunishment\b/i, /\bcalamity\b/i], themes: ['fear', 'clarity'], moods: ['anxious', 'tense'], tones: ['grounding', 'direct'], practice: 'breathe' },
  { patterns: [/\bfriend/i, /\bpeople\b/i, /\bparent/i, /\bbenevolent\b/i, /\bkind/i, /\blove for men\b/i], themes: ['compassion', 'balance'], moods: ['lonely', 'disconnected'], tones: ['gentle', 'practical'], practice: 'observe' },
  { patterns: [/\bself\b/i, /\bbody\b/i, /\bperson\b/i, /\bname\b/i], themes: ['identity', 'clarity'], moods: ['confused', 'searching'], tones: ['spacious', 'direct'], practice: 'observe' },
  { patterns: [/\bheaven\b/i, /\btao\b/i, /\bway\b/i, /\bvirtue\b/i, /\bdecree\b/i], themes: ['trust', 'balance'], moods: ['searching', 'anxious'], tones: ['spacious', 'grounding'], practice: 'pause' },
];

const DEFAULT_PROFILE_BY_SOURCE = {
  'dhammapada-muller': {
    themes: ['discipline', 'clarity', 'presence'],
    moods: ['restless', 'searching'],
    tones: ['direct', 'grounding'],
    practice: 'observe',
  },
  'analects-legge': {
    themes: ['discipline', 'balance', 'clarity'],
    moods: ['stuck', 'searching'],
    tones: ['practical', 'direct'],
    practice: 'observe',
  },
  'tao-teh-king-legge': {
    themes: ['simplicity', 'balance', 'stillness'],
    moods: ['overwhelmed', 'restless'],
    tones: ['spacious', 'poetic'],
    practice: 'pause',
  },
};

const scoreProfile = (content, sourceSlug) => {
  const lower = content.toLowerCase();
  const defaultProfile = DEFAULT_PROFILE_BY_SOURCE[sourceSlug];
  const themeScores = new Map(defaultProfile.themes.map((tag, index) => [tag, 3 - index]));
  const moodScores = new Map(defaultProfile.moods.map((tag, index) => [tag, 3 - index]));
  const toneScores = new Map(defaultProfile.tones.map((tag, index) => [tag, 3 - index]));
  const practiceScores = new Map([[defaultProfile.practice, 2]]);

  for (const rule of KEYWORD_RULES) {
    const hits = rule.patterns.reduce(
      (count, pattern) => (pattern.test(lower) ? count + 1 : count),
      0,
    );
    if (hits === 0) {
      continue;
    }
    for (const tag of rule.themes ?? []) {
      themeScores.set(tag, (themeScores.get(tag) ?? 0) + hits * 2);
    }
    for (const tag of rule.moods ?? []) {
      moodScores.set(tag, (moodScores.get(tag) ?? 0) + hits * 2);
    }
    for (const tag of rule.tones ?? []) {
      toneScores.set(tag, (toneScores.get(tag) ?? 0) + hits);
    }
    if (rule.practice) {
      practiceScores.set(rule.practice, (practiceScores.get(rule.practice) ?? 0) + hits * 2);
    }
  }

  const sortedThemes = [...themeScores.entries()]
    .sort((left, right) => right[1] - left[1])
    .map(([tag]) => tag);
  const sortedMoods = [...moodScores.entries()]
    .sort((left, right) => right[1] - left[1])
    .map(([tag]) => tag);
  const sortedTones = [...toneScores.entries()]
    .sort((left, right) => right[1] - left[1])
    .map(([tag]) => tag);
  const sortedPractices = [...practiceScores.entries()]
    .sort((left, right) => right[1] - left[1])
    .map(([tag]) => tag);

  return {
    themes: sortedThemes.slice(0, 3),
    moods: sortedMoods.slice(0, 2),
    tones: sortedTones.slice(0, 2),
    practice: sortedPractices[0] ?? defaultProfile.practice,
  };
};

const buildTitle = (content, fallback) => {
  let working = cleanWhitespace(content.replace(/^["']+|["']+$/g, ''));
  working = working.replace(/^(?:\d+\.\s*)+/, '');
  for (const prefix of COMMON_PREFIXES) {
    working = working.replace(prefix, '');
  }
  for (const prefix of COMMON_PREFIXES) {
    working = working.replace(prefix, '');
  }
  working = working.replace(/^['" -]+/, '');

  const words = working
    .replace(/[^A-Za-z0-9' -]/g, ' ')
    .split(/\s+/)
    .map((word) => word.replace(/^['-]+|['-]+$/g, ''))
    .filter(Boolean);
  const significant = words.filter(
    (word) => !STOP_WORDS.has(word.toLowerCase()) && !/^\d+$/.test(word),
  );
  const chosen = (significant.length >= 4 ? significant.slice(0, 4) : words.slice(0, 4)).join(' ');
  return chosen ? titleCase(chosen.toLowerCase()) : fallback;
};

const buildInterpretation = (theme, slug) =>
  pick(INTERPRETATIONS[theme] ?? INTERPRETATIONS.clarity, hashString(`${slug}-i`));

const buildReflection = (theme, slug) =>
  pick(REFLECTIONS[theme] ?? REFLECTIONS.clarity, hashString(`${slug}-r`));

const buildPracticePrompt = (practice, slug) =>
  pick(PRACTICE_PROMPTS[practice] ?? PRACTICE_PROMPTS.observe, hashString(`${slug}-p`));

const buildDepth = (wordCount) => {
  if (wordCount <= 22) {
    return { lengthLabel: 'short', depthTag: 'quick' };
  }
  if (wordCount <= 70) {
    return { lengthLabel: 'medium', depthTag: 'balanced' };
  }
  return { lengthLabel: 'long', depthTag: 'deep' };
};

const buildDifficulty = (themes, wordCount, sourceSlug) => {
  if (wordCount > 95 || themes.includes('paradox')) {
    return 'challenging';
  }
  if (
    wordCount > 40 ||
    themes.includes('discipline') ||
    themes.includes('fear') ||
    themes.includes('identity') ||
    sourceSlug === 'analects-legge'
  ) {
    return 'moderate';
  }
  return 'gentle';
};

const buildContentType = (wordCount, sourceSlug) => {
  if (sourceSlug === 'dhammapada-muller' && wordCount <= 26) {
    return 'quote';
  }
  if (wordCount <= 24) {
    return 'aphorism';
  }
  return 'passage';
};

const makeTeaching = ({ slug, sourceSlug, fallbackTitle, content }) => {
  const cleanedContent = cleanWhitespace(content);
  const wordCount = cleanedContent.split(/\s+/).filter(Boolean).length;
  const profile = scoreProfile(cleanedContent, sourceSlug);
  const primaryTheme = profile.themes[0];
  const { lengthLabel, depthTag } = buildDepth(wordCount);
  const difficultyLevel = buildDifficulty(profile.themes, wordCount, sourceSlug);
  const tagNames = unique([
    ...profile.themes,
    ...profile.moods,
    ...profile.tones,
    profile.practice,
    depthTag,
  ]);

  return {
    slug,
    source_slug: sourceSlug,
    title: buildTitle(cleanedContent, fallbackTitle),
    content: cleanedContent,
    content_type: buildContentType(wordCount, sourceSlug),
    interpretation: buildInterpretation(primaryTheme, slug),
    reflection_question: buildReflection(primaryTheme, slug),
    practice_prompt: buildPracticePrompt(profile.practice, slug),
    length_label: lengthLabel,
    difficulty_level: difficultyLevel,
    tag_names: tagNames,
  };
};

const parseDhammapada = () => {
  const text = readReference('dhammapada_muller.txt');
  const lines = text.split(/\r?\n/);
  const chapterHeadingPattern = /^Chapter\s+[IVXLCDM]+\.\s+(.+)$/;
  const chapters = [];
  let currentChapter = null;

  for (const rawLine of lines) {
    const line = rawLine.trim();
    if (/^\*\*\* END OF THE PROJECT GUTENBERG EBOOK/i.test(line)) {
      break;
    }
    const chapterMatch = line.match(chapterHeadingPattern);
    if (chapterMatch) {
      currentChapter = { title: cleanWhitespace(chapterMatch[1]), verses: [] };
      chapters.push(currentChapter);
      continue;
    }
    if (!currentChapter) {
      continue;
    }
    const verseMatch = line.match(/^(\d+)\.\s*(.*)$/);
    if (verseMatch) {
      currentChapter.verses.push({
        number: Number(verseMatch[1]),
        lines: [verseMatch[2]],
      });
      continue;
    }
    const currentVerse = currentChapter.verses.at(-1);
    if (!currentVerse || !line) {
      continue;
    }
    currentVerse.lines.push(line);
  }

  return chapters.flatMap((chapter) =>
    chapter.verses.map((verse) => {
      const content = verse.lines.join(' ');
      const slug = `dhammapada-${String(verse.number).padStart(3, '0')}-${slugify(
        buildTitle(content, `Dhammapada ${verse.number}`),
      )}`;
      return makeTeaching({
        slug,
        sourceSlug: 'dhammapada-muller',
        fallbackTitle: `Dhammapada ${verse.number}`,
        content,
      });
    }),
  );
};

const parseAnalects = () => {
  const text = readReference('analects_legge.txt');
  const lines = text.split(/\r?\n/);
  const bookHeadingPattern = /^BOOK\s+([IVXLCDM]+)\.\s+(.*)$/;
  const chapterHeadingPattern = /^\s*CHAP(?:TER)?\.?\s*([IVXLCDM]+)\.\s*(.*)$/i;
  const teachings = [];
  let currentBook = null;
  let currentChapter = null;

  const flushChapter = () => {
    if (!currentBook || !currentChapter) {
      return;
    }
    const content = cleanWhitespace(currentChapter.lines.join(' '));
    if (!content) {
      return;
    }
    const slug = `analects-${String(currentBook.index).padStart(2, '0')}-${String(
      currentChapter.index,
    ).padStart(2, '0')}-${slugify(buildTitle(content, `Analects ${currentBook.index}.${currentChapter.index}`))}`;
    teachings.push(
      makeTeaching({
        slug,
        sourceSlug: 'analects-legge',
        fallbackTitle: `Book ${currentBook.roman}, Chapter ${currentChapter.roman}`,
        content,
      }),
    );
  };

  for (const rawLine of lines) {
    const trimmed = rawLine.trim();
    if (!trimmed) {
      continue;
    }

    const bookMatch = trimmed.match(bookHeadingPattern);
    if (bookMatch) {
      flushChapter();
      currentChapter = null;
      currentBook = {
        roman: bookMatch[1],
        index: romanToInt(bookMatch[1]),
        title: cleanWhitespace(bookMatch[2].replace(/\.+$/, '')),
      };
      continue;
    }

    const chapterMatch = trimmed.match(chapterHeadingPattern);
    if (chapterMatch && currentBook) {
      flushChapter();
      currentChapter = {
        roman: chapterMatch[1],
        index: romanToInt(chapterMatch[1]),
        lines: chapterMatch[2] ? [chapterMatch[2]] : [],
      };
      continue;
    }

    if (currentChapter) {
      currentChapter.lines.push(trimmed);
    }
  }

  flushChapter();
  return teachings;
};

const romanToInt = (roman) => {
  const values = { I: 1, V: 5, X: 10, L: 50, C: 100, D: 500, M: 1000 };
  let total = 0;
  let previous = 0;
  for (const char of roman.toUpperCase().split('').reverse()) {
    const value = values[char] ?? 0;
    if (value < previous) {
      total -= value;
    } else {
      total += value;
      previous = value;
    }
  }
  return total;
};

const parseTao = () => {
  const text = readReference('tao_teh_king_legge.txt');
  const lines = text.split(/\r?\n/);
  const startIndex = lines.findIndex((line) => /^Ch\.\s*1\./.test(line.trim()));
  const teachings = [];
  const skippedChapters = new Set([8, 9, 15, 24, 33, 37, 64, 67, 71, 78, 81]);

  if (startIndex === -1) {
    throw new Error('Could not find Tao Teh King chapter 1');
  }

  const isChapterStart = (lineIndex, chapterNumber) => {
    const trimmed = lines[lineIndex].trim();
    if (!trimmed) {
      return false;
    }
    if (chapterNumber === 1) {
      return /^Ch\.\s*1\./.test(trimmed);
    }
    if (!new RegExp(`^${chapterNumber}(?:\\.|\\s*\\.)`).test(trimmed)) {
      return false;
    }

    let blankCount = 0;
    for (let cursor = lineIndex - 1; cursor >= 0; cursor -= 1) {
      const previous = lines[cursor].trim();
      if (!previous) {
        blankCount += 1;
        continue;
      }
      break;
    }
    return blankCount >= 2;
  };

  let index = startIndex;
  for (let chapterNumber = 1; chapterNumber <= 81; chapterNumber += 1) {
    while (index < lines.length && !isChapterStart(index, chapterNumber)) {
      index += 1;
    }

    if (index >= lines.length) {
      throw new Error(`Could not find Tao chapter ${chapterNumber}`);
    }

    const collected = [];
    const firstLine = lines[index].trim();
    let firstText = '';
    if (chapterNumber === 1) {
      firstText = firstLine.replace(/^Ch\.\s*1\.\s*/, '');
    } else if (new RegExp(`^${chapterNumber}\\.\\s+1\\.\\s*`).test(firstLine)) {
      firstText = firstLine.replace(new RegExp(`^${chapterNumber}\\.\\s+1\\.\\s*`), '1. ');
    } else if (/^\d+\.\s/.test(firstLine)) {
      firstText = firstLine.replace(/^\d+\.\s*/, '');
    }
    if (firstText) {
      collected.push(firstText);
    }

    index += 1;

    while (index < lines.length) {
      const trimmed = lines[index].trim();
      if (/^PART\s+\d+\./.test(trimmed)) {
        index += 1;
        continue;
      }
      if (chapterNumber < 81 && isChapterStart(index, chapterNumber + 1)) {
        break;
      }
      collected.push(trimmed);
      index += 1;
    }

    if (skippedChapters.has(chapterNumber)) {
      continue;
    }

    const content = cleanWhitespace(collected.join(' '));
    const slug = `tao-chapter-${String(chapterNumber).padStart(2, '0')}-${slugify(
      buildTitle(content, `Tao Chapter ${chapterNumber}`),
    )}`;
    teachings.push(
      makeTeaching({
        slug,
        sourceSlug: 'tao-teh-king-legge',
        fallbackTitle: `Tao Chapter ${chapterNumber}`,
        content,
      }),
    );
  }

  return teachings;
};

const dhammapadaTeachings = parseDhammapada();
const analectsTeachings = parseAnalects();
const taoTeachings = parseTao();

writeRaw('teachings_dhammapada.json', dhammapadaTeachings);
writeRaw('teachings_analects.json', analectsTeachings);
writeRaw('teachings_tao_teh_king.json', taoTeachings);

console.log(`Wrote teachings_dhammapada.json (${dhammapadaTeachings.length})`);
console.log(`Wrote teachings_analects.json (${analectsTeachings.length})`);
console.log(`Wrote teachings_tao_teh_king.json (${taoTeachings.length})`);
