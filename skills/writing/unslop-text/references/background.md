# Background

This file explains where the nine principles come from, so that you can judge edge cases and explain an edit when someone asks. The source is Clark, T. H., Martin, M. B., and Mahowald, K. (2026), "Why is AI-generated language so hard to understand?", arXiv:2610.29162, New York University and The University of Texas at Austin.

## What the paper found

The paper measured seven features that lab studies link to reading difficulty: dropped optional words, long gaps between related words, noun stacks, nouns used as verbs, lifeless subjects with living verbs, rare word pairs, and object relative clauses. Frontier models (Claude, GPT-5.6, GLM, Kimi) used most of them more often than paraphrases with the same meaning did. Against human writing, all nine frontier and near-frontier models used more lifeless subjects with living verbs and more rare word pairs.

The proposed cause is training pressure. Human language evolved to get a message across to a reader with limited memory. Models are increasingly rewarded for correct answers in math and code, where shorter output wins. In a small experiment, adding a length penalty to training made a model drop optional words like "that" almost every time, even in sentence types that it never trained on.

## Two different minds

| | Human reader | Large language model |
| --- | --- | --- |
| Memory | Small and lossy; older words fade as new ones arrive | Attends to the full context window with no decay |
| Reading order | Strictly left to right, committing to a parse as it goes | Can weigh every token against every other |
| Cost of an unexpected word | Slower reading; rare words and word pairs take measurably longer | Little extra cost; trained on far more text than any person reads |
| Cost of a long gap between related words | High: the first word must be held until its partner arrives | Low: distance barely matters |
| What shaped its language | Centuries of pressure to be understood by other humans | Post-training rewards for correct answers, often under a length or context limit |
| What it optimizes | A balance: easy to say and easy to understand | Increasingly, information per token |

Larger models also match human reading times worse than smaller ones, and models with artificially limited memory match them better. Superhuman memory is part of the problem.

## The pressures that shape human language

| Pressure | What people do | Effect on the reader |
| --- | --- | --- |
| Communicative efficiency | Trade off ease of saying against ease of understanding | Messages short enough to produce and clear enough to decode |
| Dependency length minimization | Keep related words close; observed across 37 languages | Low working memory load |
| Uniform information density | Spread information evenly; add optional words like "that" where the next part is hard to predict | No sudden spikes in difficulty |
| Availability | Say what comes to mind first, often familiar words and orders | Familiar phrasing that the listener also expects |
| Selection over generations | Constructions that keep failing get weeded out through grammar and convention | The surviving forms are the ones people can parse |

People make these choices by context. The same speaker keeps "that" in one sentence and drops it in the next, depending on how predictable the rest is. People also get constant feedback from listeners, through confusion, questions and blank looks, and that feedback keeps language readable.

Legal language is a known case. Earlier research found that legalese is hard because of poor writing, such as nested clauses, and not because legal ideas are complex. The same holds for AI text: the difficulty comes from form, not content.

## How models drift

1. Pretraining on human text gives a model human patterns. Base models in the study (Llama 3.1 8B, Olmo 3 7B base) stayed closest to human writing.
2. Post-training adds new goals. Within the Olmo family, difficult features grew from the base model to the instruction-tuned model to the reasoning-tuned model.
3. Rewards for correctness, especially verifiable rewards in math and code, judge only whether the answer is right. Human feedback tends to reward longer answers, so the compression pressure most plausibly comes from verifiable reward training.
4. A cost on length or context makes every saved token valuable. With no human in the loop, nothing pushes back when the savings hurt clarity.
5. The habit spreads. A 1.5 billion parameter model trained with a length penalty learned to drop "that" in sentence types that it never saw in training. It still succeeded at the task, because both forms counted as correct.

This is fixable. Claude Opus 5.5 scored lower than its predecessor Opus 5 on 19 of 21 difficulty measures across settings. Human writers can improve the same way, once they know which constructions cost readers.

## Limits of the evidence

The findings are strong on what models do and suggestive on why.

- The seven features correlate with difficulty in decades of lab research. The paper did not test whether people actually read these AI texts more slowly.
- Not every feature rose for every model in every setting. Against human writing, only lifeless subjects with living verbs and rare word pairs were higher for all nine frontier models. Effects were smaller in single-turn essays than in long chats and coding sessions.
- The study covered English only, with 10 chat topics, 5 code repositories and 7 essay prompts.
- The cause is shown in miniature. The length penalty experiment used a 1.5 billion parameter model on one simple task. It shows that the mechanism is possible, not that it is what happened inside frontier models. Transfer to unrelated constructions was weak: only one of four held-out forms shifted, and only without the regularization term.
- Most before and after pairs in this skill were written for it, and a few are adapted from model outputs quoted in the paper.
