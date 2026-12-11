# The princess's optional AI

[← Back to the front page](../README.md)

Out of the box Zelink is completely offline. The princess speaks from a set of fixed lines, and nothing leaves
your computer.

If you like, she can do more: say things that fit the moment, answer questions you type, and look up facts about
the game series. This is **off by default** and you decide whether to switch it on.

## What you need

1. **[Claude Code](https://claude.com/claude-code)** installed – the `claude` command.
2. **Signed in** with your own Claude account: run `claude` once in a terminal and follow the sign-in.
   Which plans include Claude Code is up to Anthropic; check their site.
3. In the game: **bag → ⚙ → Zelda's AI → On**.

The settings page checks this for you and tells you what is missing: not installed, not signed in, or fine.
There is no key to paste anywhere; Zelink uses your existing Claude Code sign-in and never sees your credentials.

## What is sent – and what is not

When the AI is on, a request to Claude contains exactly this:

- a fixed text describing her role,
- weekday and time,
- her posture (standing, sitting, carried …),
- the **names** of up to six open programs, and whether music is playing,
- her last few lines,
- and, if you asked something, **your typed question** and the last few questions and answers.

It does **not** contain window titles, file names, file contents, screenshots or anything you type elsewhere.
The model gets **no tools**: it cannot read files, run commands or browse.

Each line is one small request to a fast, inexpensive model. It counts against your own Claude usage.

## Looking things up

Ask her about a game of the series and she checks two fan sites before answering:

| Site | Used for | What is sent to it |
| --- | --- | --- |
| zeldawiki.wiki | Facts: characters, items, places | Only the titles of the pages she fetches |
| zeldacollection.de | Walkthroughs | Only which game's walkthrough is needed |

Your question itself is never sent to these sites. Walkthrough chapters are cached for 14 days in
`~/.cache/zelda-begleiterin/` so the site is not asked twice.

Her answers are short – two sentences, in character. She is a companion, not a search engine, and she can be
wrong.

## Switching it off

**Bag → ⚙ → Zelda's AI → Off.** From that moment no request is started. She keeps talking with her fixed lines,
and a right-click no longer opens the question field.
