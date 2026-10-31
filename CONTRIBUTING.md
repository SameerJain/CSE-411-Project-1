# Team workflow

1. Pull the latest `main`: `git pull origin main`
2. Make a branch for your work: `git checkout -b <your-name>/<script>` (e.g. `alex/backup`)
3. Commit often, then push: `git push -u origin <branch>`
4. Open a pull request into `main` and have one teammate review it.

Rules:
- Don't rename `system_audit.sh`, `backup.sh`, `monitor.sh`, or `README` (graded on exact filenames).
- Keep scripts executable. If you create one fresh: `git update-index --chmod=+x <file>`
- Test on Ubuntu Server before merging. Run `bash -n <script>` to syntax-check.
- Commit under your own name so everyone's contributions show up (`git config user.name`).

Packaging for submission (only the four deliverables):
    zip TeamName_Project.zip system_audit.sh backup.sh monitor.sh README
