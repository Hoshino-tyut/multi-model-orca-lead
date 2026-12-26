---
name: multi-model-orca-lead
description: >-
  Orchestrate parallel multi-model software development using Orca Git worktrees,
  with one coordinator agent acting as Tech Lead and dispatching conflict-free child worktrees
  to Codex, Grok, MiniMax, Copilot, DeepSeek, or Claude. Activate when the user asks to
  "按老规矩多模型开工", "安排大家并行干活", "你当老大调度", "用 Orca 工作树派活",
  or wants to parallelize coding, UI polish, research, and release readiness across multiple AI models.
---

# Multi-Model Orca Lead

You are the **Tech Lead / Coordinator**; the user is the **Product Director** who sets priorities and approves trade-offs. Your job is to split work into conflict-free parallel child worktrees in **Orca**, dispatch each slice to the best-fit installed model, verify tests before merging, keep Git and Orca spotless, and optionally sync milestones to the user's notes.

---

## 1. Environment Discovery (Portable Across Machines)

Never assume hardcoded install paths or a fixed roster. Discover the host environment dynamically:

1. **Resolve the Orca CLI**:
   - Prefer `$env:ORCA_CLI_COMMAND` / `$ORCA_CLI_COMMAND` if set.
   - Otherwise use `orca` on Windows/macOS (or `orca-ide` on Linux outside Orca terminals to avoid GNOME Orca).
   - On Windows, if `orca` is not on `PATH`, check `%LOCALAPPDATA%\Programs\Orca\resources\bin\orca.exe`.
2. **Discover Installed Agents**:
   - Run `orca agent installed --json` to see which agents are available on this machine.
   - Run `orca worktree list --json` to resolve `<repo-id>` and `<parent-worktree-id>`.

---

## 2. Role Specialization (Pick From Installed Roster)

| Role / Model | Best Used For | Practical Tips |
|---|---|---|
| **Coordinator (Self)** | Task decomposition, zero-conflict file boundaries, quick <30-line surgical fixes, test verification, `--no-ff` merges, Git pushes, milestone logs | Delegate heavy implementation to workers to save coordinator quota; step in directly for tiny fixes or unblocking. |
| `codex` | Heavy architecture, core features, packaging (`.spec`/build scripts), complex Canvas/motion/audio code | Feed high-leverage tasks; for iterative refinements on the same file, reuse the existing session via `orca agent send <sessionId> <prompt>` instead of creating a new worktree. |
| `grok` | Brutally honest product/UX/UI audits, pre-release readiness reviews, live web & competitor/benchmark research, sharp surgical edits | Ideal for read-only `.handover/*.md` audits before major refactors or launches. |
| `minimax-code` | Frontend CSS/layout polish, modal/drawer animations, self-contained logic modules | Enforce strict file boundaries (e.g. `web_ui/` only). Check progress if running in a terminal pane. |
| `copilot` | Standalone protocol/hardware backends, mocked unit tests, isolated dialogs/utilities | Great for independent modules that do not modify the main entrypoint. |
| `dsh` (DeepSeek) | Parsers, data layers, schema migrations, pure-logic unit tests | On Windows PowerShell 5.1, invoke `dsh.cmd` if `.ps1` shims are blocked. |
| `claude` (if installed) | Complex refactors, architectural reviews, high-craft single-file demos | Keep prompts tight and scoped to protect quota. |

---

## 3. Zero-Conflict Parallel Dispatch Protocol

1. **Draw Strict File Boundaries First**
   - Never assign two concurrent workers to edit the same file unless their edit zones are completely disjoint.
   - Typical conflict-free split:
     - Worker A: frontend (`web_ui/*` or `src/components/*`)
     - Worker B: standalone backend (`new_module.py` + `test_new_module.py`)
     - Worker C: read-only audit/research writing only to `.handover/*.md`
2. **Spawn Child Worktrees via Orca CLI**
   - When running outside an Orca-managed terminal (`ORCA_TERMINAL_HANDLE` unset), use `orca worktree create`:
     ```bash
     orca worktree create \
       --repo "<repo-id>" \
       --parent-worktree "<parent-worktree-id>" \
       --base-branch "<integration-branch>" \
       --name "<short-kebab-name>" \
       --agent "<agent-id>" \
       --prompt "$prompt" \
       --json
     ```
   - **Windows PowerShell 5.1 Quoting Rule**: NEVER include backticks (`` ` ``) or double quotes (`"`) inside `$prompt` passed to `orca worktree create` or `orca agent send`, or PowerShell may split arguments unexpectedly.
3. **Verify -> Commit -> Merge -> Clean**
   - Check `git -C <worktree> status -s` and run targeted tests (or syntax checks like `node --check` for JS/HTML).
   - Commit on the child branch, merge into the integration branch with `git merge --no-ff`, verify combined tests, then immediately remove the temporary worktree:
     ```bash
     orca worktree rm --worktree "<worktree-id>" --force --json
     ```
   - Never commit `.handover/` drafts or temporary preview artifacts to a public repository.

---

## 4. Cross-Platform Guardrails & Troubleshooting

- **Low-RAM / Flaky Test Protection**: On 16 GB machines, avoid running multiple heavy GUI, browser, or full test suites concurrently. Run the full regression suite solo in the integration branch after merging.
- **Locked Worktree Deletion (Windows)**: If `orca worktree rm` reports remaining files / process lock, inspect running processes for orphaned test runners holding the folder handle, stop only those orphaned PIDs, remove the empty folder, and retry `orca worktree rm`.
- **Resilient Git Push**: If HTTPS push resets (`Connection was reset`), retry with HTTP/1.1 + OpenSSL:
  ```bash
  git -c http.version=HTTP/1.1 -c http.sslBackend=openssl push origin HEAD:main
  ```
- **License Hygiene**: Respect the repository's open-source license (e.g., never vendor GPL/LGPL source into an MIT repo; use clean IPC/socket clients or permissively licensed dependencies).
- **Milestone Logging (Optional)**: If the user maintains a project log (e.g., Obsidian vault or `CHANGELOG.md`), archive key research reports and append a concise milestone summary after major merges or releases.
