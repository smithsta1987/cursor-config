# Cursor config backup – agents, rules, skills, context

**Push this repo to GitHub (one-time):**

1. Create a new repo on GitHub, e.g. `cursor-config` (empty, no README).
2. In this folder run:
   ```powershell
   git remote add origin https://github.com/YOUR_USERNAME/cursor-config.git
   git branch -M main
   git push -u origin main
   ```

---

**Restore on a new machine:**

```powershell
git clone https://github.com/YOUR_USERNAME/cursor-config.git
cd cursor-config
.\restore-cursor-config.ps1
```

(Or: `.\restore-cursor-config.ps1 -SourcePath .` to use current folder.)

Or copy `global-rules`, `skills-cursor`, and optionally `settings.json` into:

- `%USERPROFILE%\.cursor\rules\`
- `%USERPROFILE%\.cursor\skills-cursor\`
- `%APPDATA%\Cursor\User\settings.json` (merge manually if needed)

Then restart Cursor.
