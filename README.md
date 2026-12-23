# Job App Builder

A [Claude Code](https://claude.com/claude-code) kit that writes tailored 1-page resumes and cover letters in
LaTeX. It is aimed at functional technology consulting, business analysis and delivery management roles.

You interview your engagements once into a knowledge base. After that, each application means saving a job
description and running a few slash commands. Claude researches the role, plans the bullets, writes the
`.tex` files, compiles them to check they fit, and critiques the package from a hiring manager's point of view.

It is a fork of [ARPeeketi/claude-resume-kit](https://github.com/ARPeeketi/claude-resume-kit) (MIT), which
targets researchers. This fork adds the accuracy rules consulting work needs:

- **Credit levels.** Each achievement records whether you led it, co-led it, ran one workstream of it or
  contributed to it, and the verbs on the page stay inside that level. "Led" never appears for shared work.
- **Metric provenance.** Each number records where it came from: your own measurement, the client's report,
  a programme-level figure, or an estimate. Programme results are attributed to the programme, and estimates
  are hedged or dropped.
- **Client confidentiality.** Each client is rendered at a fixed naming level (named, descriptor such as
  "a Fortune 500 specialty retailer", or blind), in the cover letter as well as the resume.
- **A hard 1-page budget**, calibrated by compiling rather than estimated. If a bullet does not fit, the least
  relevant one is cut. Margins and font size are never touched.

## See it first

`examples/` holds a complete worked example for a fictional candidate, Morgan Ellis, applying for a fictional
Senior Business Analyst role:

| File | What it is |
|---|---|
| [example_jd.txt](examples/example_jd.txt) | The job description |
| [example_config.md](examples/example_config.md) | The candidate's config: contact, confidentiality levels, provenance flags, role types |
| [extractions/example_extraction.md](examples/extractions/example_extraction.md) | One engagement after `/setup-extract` |
| [experience/example_experience.md](examples/experience/example_experience.md) | One position after `/setup-build-kb`, with 2-line and 1-line bullet variants |
| [bundles/example_bundle.md](examples/bundles/example_bundle.md) | The role-type bundle that steers generation |
| [example_session_file.md](examples/example_session_file.md) | The session file for the application: JD analysis, bullet plan, edit history |
| [example_resume.pdf](examples/example_resume.pdf) / [example_cover_letter.pdf](examples/example_cover_letter.pdf) | The output, with sources in `examples/output/` |

Every person, employer and client in the examples is invented.

## How it is organised

The kit keeps the rules and your documents apart.

| Location | Holds | Versioned by |
|---|---|---|
| **This repo**, cloned to a normal local folder | `CLAUDE.md` rules, `.claude/skills/`, `reference/`, `templates/`, `helpers/`, the fictional `examples/`, the `.githooks/` commit guard | git |
| **Your data folder (`$DATA`)**, anywhere you like | `config.md`, the `STATUS.md` tracker, `jds/`, `knowledge_base/`, `kb/`, `applications/` | Your choice: a synced folder (OneDrive, Dropbox, iCloud Drive) gives you backup and version history |
| **Per-machine files** (git-ignored) | `local.json` (data path and the guard's blocked terms), `.claude/settings.local.json` (gives Claude `$DATA`) | Nothing. Recreate them from the `.example` files |

Why it is built this way:
- **Your personal data never enters git.** Contact details, client names, JDs and applications live only in
  `$DATA`, so a commit to your fork cannot publish them. The commit guard enforces this (see below).
- **Keep the clone out of synced folders.** Syncing a `.git` folder causes lock conflicts, conflict copies
  and corrupted repos.
- **Open the repo folder itself in your editor.** Claude Code loads `CLAUDE.md`, the skills and the settings
  only from the folder it starts in.

## Setup (once per machine)

**Prerequisites:**
- Claude Code (CLI, desktop app or IDE extension)
- Git (on Windows, Git for Windows, whose bash runs the commit guard)
- Python 3, for `helpers/char_count.py`
- A TeX distribution with `pdflatex` (MiKTeX, TeX Live or MacTeX) and the `moderncv` package for cover letters

**Steps:**
1. **Clone the repo** to a folder outside any synced folder, e.g. `~/repos/job-app-builder`.
2. **Create your data folder** anywhere, with these subfolders: `jds/`, `knowledge_base/extractions/`,
   `kb/`, `applications/`. Copy [examples/example_config.md](examples/example_config.md) to `config.md` in it
   and replace the fictional details with your own.
3. **Point the kit at it.** Copy `local.example.json` to `local.json` and `.claude/settings.local.example.json`
   to `.claude/settings.local.json`. In both, set the path to your data folder with forward slashes, and drop
   the `_comment` keys from the settings file. In `local.json`, list your `blocked_terms`: your name, phone,
   profile handles, real client names, contact names, target companies and req IDs.
4. **Turn on the commit guard:** `git config core.hooksPath .githooks`
5. **If the data folder is synced,** mark it to stay on the device (OneDrive: *Always keep on this device*),
   so Claude never hits a cloud-only placeholder.
6. **Open the repo folder** in your editor and start Claude Code there. Check that `/make-resume` autocompletes.

## Workflow

| Step | Command | Writes to |
|---|---|---|
| Extract one engagement (once each) | `/setup-extract` | `$DATA/knowledge_base/extractions/` |
| Build the knowledge base | `/setup-build-kb` | `$DATA/kb/` |
| Resume for a JD (save the JD in `$DATA/jds/` first) | `/make-resume "$DATA/jds/<file>"` | `$DATA/applications/<Folder>/` |
| Cover letter | `/make-cl "$DATA/applications/<Folder>/session_<name>.md"` | same folder |
| Critique (fresh session) | `/critique "$DATA/applications/<Folder>/session_<name>.md"` | same folder |
| Apply edits | `/edit-resume ...` | same folder |

Run `/clear` between stages. Each skill re-reads the session file, and the critique in particular works best
with fresh context. Application status is tracked in `$DATA/STATUS.md`.

More detail on how the kit works: [docs/DOCS.md](docs/DOCS.md).

## The commit guard

`.githooks/` runs on every commit and every commit message once `core.hooksPath` is set. It blocks:
- the per-machine config files, and personal-data files or folders that turn up in the repo (`config.md`,
  `STATUS.md`, `jds/`, `knowledge_base/`, `kb/`, `applications/`);
- your data folder's path and any value in your `local.json` `blocked_terms` (case-insensitive), in files and
  in commit messages;
- home-folder paths that contain a username (`C:\Users\<name>`, `/Users/<name>`, `/home/<name>`);
- tokens and keys that look like secrets, and key files;
- PDF and Office files outside `examples/`, recordings, emails, archives, and any file over 5 MB.

It is a safety net, not a security boundary. It only runs where the hook is enabled, and it can only block
terms you have told it about.

## Accuracy

The kit is built to stop Claude overstating your experience, but it can only be as accurate as your knowledge
base. Read every resume and cover letter before you send it. You are the one who will be asked about each line
in an interview.

## Troubleshooting

| Symptom | Fix |
|---|---|
| `/make-resume` is an unknown command | Claude was started in another folder. Open the repo folder and start a new session. |
| Claude says `$DATA` is unset or can't find `config.md` | Do setup step 3, then restart Claude Code (settings load at session start). |
| Commit blocked: "value from your local.json" | Personal data reached a repo file. Move it to `$DATA` and keep the repo text generic. |
| Commit blocked: "local.json is missing" | Do setup step 3. |
| A conflict copy (e.g. `...-<PCNAME>.md`) appears in `$DATA` | Your sync client saw edits from two machines. Merge by hand, then delete the copy. |
| `pdflatex` fails with a locked file | The sync client was uploading a build file. Rerun the compile. |
| The resume compiles to 2 pages | Something wrapped silently. Run `pdftotext -layout` on the PDF to see which element gained a line. |

## Credit and licence

Built on [claude-resume-kit](https://github.com/ARPeeketi/claude-resume-kit) by Akhil Reddy Peeketi. MIT
licence, see [LICENSE](LICENSE). Some reference files still carry the upstream National Lab and Academic cover
letter paths. They are labelled as inherited and are not used by this fork's role types.
