# Dialogue Version Control (DVC) Best Practices

## Why Version Dialogues?
1. **Context Recovery**: Easily find why a specific design decision was made.
2. **Branching Ideas**: Try different implementation paths by creating `jj` branches (bookmarks) for different chat sessions.
3. **Collaboration**: Share not just the code, but the rationale behind it.

## How to track dialogues with `jj`

### 1. The `docs/dialogue_history.md` pattern
Keep a running log of the conversation.
- At the end of a major task, append a summary.
- Format:
  ```markdown
  ## 2026-02-14: Implementation of Feature X
  - Discussed approach A vs B.
  - Decided on A because of [reason].
  - Implemented core logic in `src/feature_x.py`.
  ```

### 2. Using `jj` Revisions as "Time Travel" for Ideas
- **`jj new`**: Before starting a new experiment or a new part of the conversation, run `jj new`.
- **`jj desc`**: Give it a meaningful name like "Exploration: Async support".
- If the idea fails, `jj abandon` it. The code and the corresponding dialogue notes (if saved in the repo) will disappear from the current view but remain in history.

### 3. Tagging Revisions
Use bookmarks to label significant milestones in the conversation.
- `jj bookmark create milestone-v1`

### 4. Resolving "Mental Merge Conflicts"
If the conversation goes in circles, use `jj log` to look back at earlier states of the documentation to see where the logic diverged.
