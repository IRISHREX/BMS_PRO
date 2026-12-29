# Agent Rules

## 1. Memory Maintenance (`MEMORY.md`)
- Maintain a persistent log of user requests and work done in `MEMORY.md`.
- Every memory entry **must** contain:
  1. **Title**: What you understood the user asked you to do.
  2. **Steps Taken**: Concise list or summary of actions performed.
  3. **Resolution**: Final outcome, verification result, or current state.
- **500-Line Limit**: `MEMORY.md` must have a **maximum of 500 lines**.
  - Whenever an update causes `MEMORY.md` to exceed 500 lines, delete the **initial (oldest) memory entries** from the top of the log (preserving the file header) until the total line count is `<= 500` lines.

## 2. Task Maintenance (`TASK.md`)
- Track tasks in `TASK.md` using a **one-liner** per task.
- Each task must have one of **3 states**:
  - `pending`
  - `completed`
  - `canceled`
- **Update Timestamp**: Every time a task is added or updated (e.g., changing state or description), record/update the timestamp directly in that task line itself.
- Recommended format:
  `- [state] Task description (updated: YYYY-MM-DD HH:MM:SS)`

## 3. Git Workflow
- **Before starting any new task**: Pull the latest changes from Git (`git pull`).
- **After completing any task**: Stage, commit with a clear, descriptive commit message, and push the changes to Git (`git push`).

