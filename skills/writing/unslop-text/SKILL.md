---
name: unslop-text
description: Rewrites dense, AI-sounding English prose so a human reader can follow it on the first pass. Restores dropped function words like "that", moves subjects next to their verbs, unpacks noun stacks, replaces nouns coined as verbs ("ticket it", "calendar it"), removes living verbs on lifeless subjects ("the function swallows the error"), swaps rare word pairs for familiar phrases, puts the doer first in relative clauses and spreads new ideas evenly. Based on Clark, Martin and Mahowald (2026). Use when the user asks to unslop, deslop, clarify, simplify or make text more readable, when reviewing text an AI wrote, when an answer feels terse or hard to parse, or when writing docs, PR descriptions, commit messages, reports or replies that people must read quickly. For Spanish text use anti-slop-es.
license: MIT
metadata:
  author: Daniel Hernández
  source: "Clark, T. H., Martin, M. B., and Mahowald, K. (2026). Why is AI-generated language so hard to understand? arXiv:2610.29162"
---

# Unslop text

Text is hard to read when the writer saves words at the reader's expense. Recent AI models do this more than people do. They pick short, dense constructions that cost the reader working memory and prediction effort. This skill finds those constructions and rewrites them, so that the text takes less time to understand even when it gets longer.

> Spend words where the reader needs them, not where the writer saves them.

## Why AI text gets hard

A human reader goes left to right, one word at a time, with a small memory that fades, and guesses what comes next. A model sees the whole context at once and forgets nothing. Text that is easy for the model can be hard for the person. Three things cause almost all of the difficulty:

1. **Working memory load.** A word that opens a relationship, like a subject waiting for its verb, must be held until its partner arrives. Long gaps are heavy.
2. **Prediction failure.** Rare words and rare word pairs slow the reader down, and several surprises in a row add up.
3. **Reanalysis.** When a word breaks the reader's expectation about its role, like a noun used as a verb or an object acting like a person, the reader backtracks and reparses.

Models feel almost none of these costs. Training that rewards correct answers under a length limit pushes them to always pick the shortest form. People pick the short or long form depending on context, and models under that pressure pick the short form every time. The background, the evidence and its limits are in [references/background.md](references/background.md).

## Run it

1. **Read the text aloud in your head, at speaking pace.** Mark every spot where you stumble, slow down or need to reread. Those marks show where a reader's memory or prediction failed.
2. **Audit.** Go through the nine principles below and list each problem with its sentence. One sentence can fail several principles at once.
3. **Find the doer and the action.** For each marked sentence, ask who does what. Make that the subject and the verb, and keep them close together.
4. **Unpack the compressions.** Expand noun stacks, coined verbs, personified objects and invented word pairs into plain phrases.
5. **Restore the signposts.** Put back "that", "of" and "in order to" where the next part is long or easy to misparse.
6. **Then cut, for real.** Delete padding, repeated points and empty hedges. Never cut grammar to save words.
7. **Check.** Run the checklist at the end. Read the result aloud again. It should read smoothly on the first pass.

When you edit someone else's text, keep their meaning, facts, terms of art and voice. Change the form, not the content. When you write new text yourself, apply the principles while drafting, because your own first draft will lean toward the dense style.

Report the edit as the rewritten text, followed by a short list of the main changes grouped by principle, unless the user only wants the text.

## The nine principles

The first seven each answer one difficult feature that the paper measured. The last two address the pressure behind them.

### 1. Keep the small words that signal structure

Keep optional function words, like "that", "of", "in order to", "so that" and "all of", when what follows is long, surprising or easy to misparse. These words cost one token and tell the reader what kind of phrase is coming. Models trained under a length penalty dropped them in more than 98% of cases, regardless of context.

| Before | After |
| --- | --- |
| The fix the team shipped broke the tests we added. | The fix that the team shipped broke the tests that we added. |
| She knew the vendor her manager recommended had missed the deadline. | She knew that the vendor her manager recommended had missed the deadline. |

This is not a blanket rule. "I think it's fine" needs no "that". Add the word where a reader could stumble, not everywhere.

### 2. Keep related words close together

Put a subject near its verb and a verb near its object. If a phrase must sit between them, keep it short or move it to its own sentence. Human languages keep these gaps shorter than chance would, and models with perfect memory feel no such pull.

| Before | After |
| --- | --- |
| The script that the contractor who left in March wrote last year still fails. | A contractor wrote the script last year and left in March. It still fails. |
| Projects finished on weekends, during school events, or over the summer could all count. | All of these projects could count: ones finished on weekends, during school events, or over the summer. |

To spot it, note where you start waiting. If you hold a noun for more than about eight words before its verb, split the sentence.

### 3. Unstack noun piles

Never stack three or more nouns as modifiers. Unpack them with prepositions, verbs or a possessive. A noun stack hides which word modifies which, and readers slow down on new compounds.

| Before | After |
| --- | --- |
| Session token refresh failure handling is fixed. | We fixed how the app handles failures when it refreshes a session token. |
| Summer park district classes are popular. | Classes run by the park district in summer are popular. |

Established compounds that readers know as one unit, like "coffee shop", "credit card" or "pull request", are fine.

### 4. Use verbs as verbs

Do not coin a verb from a noun on the spot. Use the verb phrase that the reader expects. When a word changes part of speech, the reader has to reclassify it mid-sentence. Conversions that readers already know, like "email someone" or "text me", are fine.

| Before | After |
| --- | --- |
| So yes, calendar it. | So yes, put it on your calendar. |
| Let's sunset the old API and ticket the migration. | Let's retire the old API and open a ticket for the migration. |
| High inventory cushions price spikes. | High inventory softens the effect of price spikes. |

### 5. Give living verbs to living subjects

Verbs like "eat", "want", "promise", "hope", "swallow", "bite", "forget", "know", "love" and "hate" belong to people and animals. For objects and abstractions, say what actually happens. Readers use "is this thing alive?" as a cue for who is doing what, and a lifeless subject with a living verb breaks it. This was the one feature where every frontier model exceeded human writing.

| Before | After |
| --- | --- |
| The function swallows the error and returns False. | The function catches the error, doesn't report it, and returns False. |
| This is where the asymmetry bites. | This is where the asymmetry causes problems. |
| The docstring promises these files are skipped. | According to the docstring, these files are skipped. |
| The conversation is eating its own tail. | We keep returning to the same points. |

A deliberate metaphor in creative or persuasive writing is fine when it is used once, with enough context to land.

### 6. Prefer familiar word combinations

Use phrases that readers have seen before. If you invent a new pairing, define it the first time or replace it. Predictable words are read faster. Common phrases look redundant to a compression objective, which is exactly why they help readers.

| Before | After |
| --- | --- |
| This is quietly draining the reader-patience budget. | This is testing the reader's patience. |
| Every test was verified red against the original source. | We confirmed that every test fails on the original code. |
| That's the papercut people feel day to day. | That's the small, constant annoyance that people notice every day. |

To spot it, ask whether a coworker would say the phrase aloud. If not, rewrite it.

### 7. Put the doer first in relative clauses

Prefer "the engineer who wrote the code", where the noun does the action, over "the code the engineer wrote", where something is done to the noun, when the clause is long. If you keep the second form, keep its "that". Object relative clauses put words out of their usual order and lengthen the gap between related words.

| Before | After |
| --- | --- |
| The report the committee the board appointed rejected is back. | The board appointed a committee, and the committee rejected the report. The report is back. |
| A name he'd never hear anyone use. | A name that he'd never hear anyone use. |

### 8. Spread information evenly

Aim for about one new idea per clause. Follow a dense sentence with a lighter one. Never pack three new terms into one phrase. People spread information evenly and add optional words where content gets dense, which keeps the reader's load steady.

| Before | After |
| --- | --- |
| Austin's unusually high inventory cushions supply-constrained-market price spikes. | Austin has an unusually large number of homes for sale. That keeps prices steadier than in markets where supply is tight. |

### 9. Write for the reader's budget, not your own

Judge a sentence by how long it takes to understand, not by how many words it has. Be concise by cutting ideas and filler, never by cutting structure.

| Cut this (padding) | Keep this (structure) |
| --- | --- |
| "It is worth noting that", "In order to effectively", "basically", repeated summaries | "that" before a long clause, "of" in "the roof of the old house", a full verb instead of a coined one |

In long exchanges density creeps up as context builds. The effects in the paper were stronger in 12-turn chats and coding sessions than in single essays. Re-explain terms that were defined many turns ago, and reread late replies as if they were the first one.

## A sentence that fails three principles

> Good catch, that setup step silently eats the deploy window; ticket it.

It has a lifeless subject with a living verb ("step eats"), a stacked noun ("deploy window") and a noun turned into a verb ("ticket it"). A version for the reader:

> Good catch. That setup step uses up the time we set aside for deploying, and nobody notices. Please open a ticket for it.

It is longer. It is also faster to read, because nothing has to be decoded.

## Where to look first

These are the places where dense constructions cluster in AI output:

- Status updates, summaries and closing lines of long chats.
- Commit messages, PR descriptions and changelogs, where noun stacks and dropped articles pile up.
- Code comments and docstrings, where functions "swallow", "eat" and "know" things.
- Test names and descriptions, like "verified red against source".
- Headlines and bullet points, where verbs disappear and nouns stack.

## Do not

- Do not add "that" or prepositions everywhere. Add them where the next part is long, surprising or ambiguous.
- Do not pad to look readable. Longer is fine only when each added word removes decoding work.
- Do not change facts, numbers, names, code identifiers or established technical terms.
- Do not flatten deliberate style, like fiction, poetry or a single persuasive metaphor that lands.
- Do not replace one invented phrase with another invented phrase.

## Checklist

- [ ] Optional "that" is kept before long or surprising clauses (1)
- [ ] No subject waits more than about eight words for its verb (2)
- [ ] No stacks of three or more nouns, except established terms (3)
- [ ] No nouns pressed into service as verbs on the spot (4)
- [ ] Objects and abstractions do not eat, bite, promise, want or swallow (5)
- [ ] Every phrase is one that a colleague might say aloud (6)
- [ ] Long relative clauses put the doer first, or keep their "that" (7)
- [ ] Each clause carries roughly one new idea (8)
- [ ] Cuts removed padding, not grammar (9)
- [ ] Read aloud at speaking pace, the text has no spot where you stumble

## Prompt for other agents

When the user wants a standing instruction for an AI, give them this block to paste into a prompt or a style setting:

```text
Write for a human reader with limited working memory.
- Keep subjects close to their verbs; split sentences instead of nesting clauses.
- Keep "that" before long or surprising clauses.
- Don't stack three or more nouns; use prepositions instead.
- Don't turn nouns into verbs (no "calendar it", "ticket it").
- Don't give objects human actions (no "the function swallows", "the bug bites").
- Use common, familiar phrases; define any new term on first use.
- Be concise by cutting filler and repeated points, never by cutting grammar.
```

In long conversations, repeat the request every so often, because density tends to creep back.
