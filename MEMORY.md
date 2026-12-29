# Memory

> Rule: Maximum 500 lines. If this file exceeds 500 lines, delete the initial (oldest) memory entries to stay within 500 lines.

## 1. Run Smart Hospital project locally (2026-12-29)
- **Title**: Run the Smart Hospital PHP/CodeIgniter project locally.
- **Steps Taken**:
  - Inspected workspace structure (`smart_hospital_src/`, `router.php`, `application/config/database.php`, `application/config/config.php`).
  - Verified PHP 8.2.12 (`C:\xampp2\php\php.exe`) and MySQL connectivity to `new_schema` on `localhost:3306` (207 tables).
  - Started the PHP built-in development server on `localhost:8080` using `smart_hospital_src/router.php` and verified HTTP 200 response.
- **Resolution**: Project is running locally at `http://localhost:8080` and connected to the `new_schema` database.

## 2. Create AGENT.md, TASK.md, and MEMORY.md (2026-12-29)
- **Title**: Create `AGENT.md`, `TASK.md`, and `MEMORY.md` with rules to maintain memory (max 500 lines, FIFO trimming, structured with title, steps taken, resolution) and one-liner tasks (states: `pending`, `completed`, `canceled`, with inline update timestamp).
- **Steps Taken**:
  - Checked that `AGENT.md`, `TASK.md`, and `MEMORY.md` did not already exist in the repository root.
  - Created `AGENT.md` defining the memory (500-line cap, FIFO pruning, required fields) and task (one-liner, 3 states, inline update timestamp) rules.
  - Created `TASK.md` and `MEMORY.md` initialized with the current session's tasks and memory entries.
- **Resolution**: All three files are created in the workspace root and populated according to the rules.

## 3. Add Git workflow rule to AGENT.md (2026-12-29)
- **Title**: Add a rule in `AGENT.md` requiring `git pull` before starting any new task and committing and pushing changes after completing a task.
- **Steps Taken**:
  - Added Section 3 (`Git Workflow`) to `AGENT.md` specifying `git pull` before new tasks and proper commit + `git push` after task completion.
  - Updated `TASK.md` and `MEMORY.md` to track the rule addition.
- **Resolution**: `AGENT.md`, `TASK.md`, and `MEMORY.md` are updated with the Git workflow rule.
