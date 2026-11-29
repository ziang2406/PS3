---
name: tp
description: Run the BUSFIN 8200 PS3 traceable prompt workflow when the student begins a substantive request with @TP or explicitly invokes $tp.
---

# @TP — Traceable Prompt

Use this workflow only in the designated PS3 workspace. Before substantive work, read Sections 1–2 and Appendix A of `materials/Problem Sets AI Policy[57].pdf`. Administrative requests do not require snapshots. If a substantive request lacks an explicit invocation, ask the student to begin it with `@TP` or invoke `$tp`.

1. Identify the problem set item. If unclear, ask before substantive work.
2. Review Git status and stage the current project work needed to capture the pre-interaction state, including relevant new files. Do not force-add ignored files or stage credentials. If the snapshot scope is unclear, resolve it before proceeding. Commit the snapshot, using an empty commit when there are no changes. Verify the commit and record its full hash.
3. Perform only the requested assistance permitted by the course policy. For math, review or diagnose the student's existing work without supplying missing derivations or implementing corrections. For economic reasoning, critique the student's own written answer without generating or editing its reasoning. Formatting or translation may preserve existing substantive work. For empirical coding, require a student-authored specification or initial code before implementation. If an unspecified substantive decision is necessary, ask the student to decide and update their specification before implementing it.
4. Append one entry to the root `AI_INTERACTIONS.md`, creating the file on first use. Preserve every prior entry verbatim. Include the item, exact substantive prompt, purpose, pre-interaction commit hash, assistance provided, files inspected, files directly modified, errors or omissions or ambiguities identified, substantive mathematical or economic or empirical suggestions, assistance categories (math review, economic reasoning review, empirical implementation, code debugging, formatting or translation, or other), and any grouped follow-ups. Group only when explicitly requested, for minor related debugging or formatting on the same item in the same work session. If a later request arrives after the entry is committed, preserve the original entry and record the new interaction separately.
5. Commit the post-interaction state, including the appended log. Use an empty commit if there are no changes to commit. Verify the commit and report its hash along with the pre-interaction hash. Publishing requires separate authorization.

If a required commit or the log append fails, stop substantive work and repair the record before continuing. Do not invent or backdate snapshots. If assistance already given must be documented while a decision is pending, record what actually occurred and close the interaction before starting a separate substantive request. `AI_USAGE.md` is the final summary prepared after the problem set is complete under Section 2(e).
