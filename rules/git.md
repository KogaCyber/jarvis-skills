# Git Rules

## Commit Messages
- Format: `type: short description`
- Types: `feat`, `fix`, `refactor`, `docs`, `chore`, `test`, `ci`
- Under 72 chars, no period at the end
- Examples:
  - `feat: add broker lookup by MC number`
  - `fix: handle empty response from geocoder`
  - `refactor: split lib.rs from main.rs`

## Workflow
- Commit logical units — one feature/fix per commit, not "update everything"
- Never commit: `.env`, `node_modules/`, `target/`, credentials, session files, large binaries
- Run tests before committing when they exist
- Push only when I say push

## Branches
- `main` = production-ready
- Feature branches: `feat/description` or `fix/description`
- No force-push to main

## Before Push
1. Tests pass
2. Formatter/linter clean (fmt, clippy, eslint — whatever the stack uses)
3. No debug leftovers (`console.log`, `dbg!`, stray prints)
4. No hardcoded secrets — grep for keys, tokens, passwords before every push
