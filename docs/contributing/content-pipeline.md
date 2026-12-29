# Content pipeline

How a game, a question set, a story text or a character goes from an idea to what a child sees. It applies to work
written by a person and to work made with an AI tool alike. Nothing is published because a tool produced it.

```text
curriculum goals -> outline -> generation -> independent checks -> character visual sheet -> human approval -> publish
```

## 0. No child data

No name, birth year, answer, progress file, practice summary tied to a person, or message from a parent is ever given
to a content tool. Tools work from the curriculum and the project's own documents only.

## 1. Curriculum goals

Name the competency ids and the grade. Sources: the subject's competency reference (for mathematics,
[the competency reference](../product/MATH-COMPETENCY-REFERENCE.md)).

## 2. Outline

Before any code: what the child does, the examples per level of difficulty, the mistakes each wrong answer stands for,
and the feedback that explains. See [learning principles](../product/learning-principles.md).

## 3. Generation

Write the generator or the texts. Questions come from a deterministic generator wherever possible, so that every
possible question can be tested.

## 4. Independent checks

Done by someone, or a tool run, other than the one that wrote the content.

| Check | Question | How |
|---|---|---|
| Correctness | Is every right answer right, and only that one? | tests over many seeds and every tier |
| Age fit | Are the numbers, words and length right for the grade? | reading-level table in [style and glossary](../product/style-and-glossary.md) |
| Translation | Do `en` and `fr` say the same thing, naturally? | read by someone fluent in both |
| Safety | Anything frightening, unfair, stereotyped, commercial or copied? | read every text and look at every picture |

## 5. Character visual sheet

For each new character: name, island, one-line idea, shapes and colours, the young, middle and grown forms, a text
description for screen readers, and confirmation that it is original (not a copy or look-alike of an existing
character) and that the name was searched for trademarks.

## 6. Human approval

The owner approves the pull request. The approval covers what the child will see and hear, not only the code.
