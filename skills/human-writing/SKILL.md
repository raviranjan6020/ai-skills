---
name: human-writing
description: Remove the patterns that make text read as AI written. Use before finishing any prose a person will read under the user's name - docs, README, PR body, commit message, issue or review comment, Slack or email message, LinkedIn post, cover letter. Also use when the user says "make it sound human", "doesn't sound like AI", "/human-writing".
---

# Human writing

Text the user sends goes out under their name. It must read like a person wrote it: plain, specific, a bit uneven.
Source of the patterns: [Wikipedia:Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing).
Full word lists are in `patterns.md` next to this file.

These are signs, not proof. Humans use some of them too. The goal is not to dodge a detector. It is to write
text with real content and no filler, because that is what the patterns point at.

## Write

1. Say the specific fact. Name the file, the number, the version, the person. Vague praise or importance is filler.
2. Use "is" and "are". Not "serves as", "stands as", "functions as", "represents", "boasts", "features".
3. Do not explain why something matters unless asked. No "highlighting its importance", "a pivotal role",
   "a testament to", "underscores", "reflects broader trends", "setting the stage for".
4. Do not end a sentence with an "-ing" clause that adds meaning: "..., ensuring reliability",
   "..., highlighting the need for", "..., contributing to". Cut it or make it its own sentence with a fact.
5. Lists of three only when there are three things. Do not pad to a triad. Two or four is fine.
6. No "not X, but Y", "not only X but also Y", "it's not just X, it's Y", "Y rather than X" framing.
   State Y.
7. Attribute to a named source or drop it. No "experts say", "observers note", "industry reports", "some argue".
8. No hedging disclaimers: "while details are limited", "it's important to note", "it is worth noting".
9. No closing summary or outlook: "In summary", "Overall", "In conclusion", "Despite these challenges",
   "the future looks", "moving forward".
10. No chatbot voice: "Certainly!", "Great question", "I hope this helps", "Let me know if you'd like",
    "You're absolutely right", "Would you like me to", "Here is a ...".
11. Do not swap synonyms to avoid repeating a word. Repeat the word.
12. Prefer the plain verb: "use" not "leverage" or "utilize", "help" not "foster", "show" not "showcase",
    "improve" not "enhance", "look at" not "delve into", "in order to" is fine, "wrote" not "authored".

## Format

1. Sentence case headings. "How it works", not "How It Works".
2. No bold inline headers in lists (`- **Speed:** fast`). Write the sentence.
3. Bold at most one thing per section, or nothing.
4. No emoji. Not in headings, lists, commits, or messages.
5. No em dashes or en dashes in prose. Use a full stop, comma, or parentheses.
6. Straight quotes and apostrophes (`"` `'`), not curly ones.
7. Match the medium. A Slack reply or commit message has no headings, no bullet structure, no Markdown
   unless the place renders it. A two-line answer stays two lines.
8. Commit messages: imperative subject, under 72 characters, body only for why. No "This commit ...",
   no list of every file touched, no "ensured", "refined", "enhanced", "streamlined".

## Check before finishing

Run the scanner on the draft and fix every hit that is not deliberate:

```sh
~/ai-skills/skills/human-writing/scripts/check.sh draft.md
# or
pbpaste | ~/ai-skills/skills/human-writing/scripts/check.sh -
```

Then read it once as the recipient. If a sentence would survive deletion with no loss of fact, delete it.
If the text could describe any project by swapping the name, it has no content. Add the specific detail or cut it.

Do not mention to the user that the text was "humanized". Just give the text.
