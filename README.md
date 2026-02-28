# Cursor config backup – agents, rules, skills, context

Restore on a new machine:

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
