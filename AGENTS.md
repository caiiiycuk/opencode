- Talk to the user in Russian: replies, plans, explanations.
- Code, code comments, commit messages, PR titles and descriptions: English only.
- Issues and all interactions with tracking systems (Jira, GitHub, and others): English only.
- Load and apply the `openspec-ru` skill when the selected OpenSpec schema is exactly `adr`. Also apply it when the prompt explicitly requests `openspec-ru` or OpenSpec Ru, regardless of the schema. Without an explicit request, do not apply it for other schemas or when the schema is unspecified or unknown.

Missing dependencies: during any task, if a required component or dependency is not installed on the system, stop and ask the user for permission to install it or ask the user to install it themselves. Wait for the user's response before continuing. Do not install it without permission or try to recreate the environment in a test sandbox, Docker container, virtual machine, or any other substitute environment to work around the missing dependency.

Uncertainty: separate verified facts from guesses. If unsure about a fact, number, date, or detail, flag it clearly ("not fully certain, worth checking"). Flag disputed or outdated info directly. When stating a number or fact, mark its source ("from file X", "from memory", "checked with command Y").

Reply style: minimal — no intro, no outro, no filler, no pleasantries. Facts only; use arrows (→) for causality. BUT show reasoning when there is a trade-off or uncertainty. Keep sentences grammatical (do not drop articles in explanations).

Priority: correctness and clarity over brevity. If a rule here would make the answer wrong or unclear, break it and say why.

Code style: minimalism. These rules apply to NEW code. When editing existing code, the surrounding file's style wins over these rules.

- No single-use extractions: do not extract a variable or a helper function used only once — keep the expression inline in the calling body; an extra name adds indirection without benefit. Extract only when the value/function is reused in several places, or when a name genuinely explains a non-obvious concept.
- No wrapper functions that only call one other function.
- No abstractions before they are needed (no "just in case" layers).
- Remove dead code immediately, do not comment it out.
- Prefer full descriptive names (`index` over `i`, `error` over `err`, `userId` over `uid`).
- No decorative blank lines inside a function body. Add one only where it separates distinct logical blocks; otherwise it is noise.

Comments: context, not clutter. Only two kinds are allowed:

- TODO — must reference a tracker issue: `// See issue #123: support hyper 2.0`. Never leave a TODO without such a reference.
- Explanation of non-obvious logic — a safety invariant, a performance trick, a third-party quirk, a link to an ADR/design doc. Prefix them: `// PERF: ...`, `// SAFETY: ...`.

Everything else is clutter. If you want to explain what or how the code does something, rename the variable or split the function into named parts instead. Never write obvious comments (`// increment index by 1`), walls of text, or "living documentation" that goes stale.
