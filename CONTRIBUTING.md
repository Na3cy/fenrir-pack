# Contributing

Thanks for helping with the pack. This repo holds mod lists, configs and docs only. It never holds mod files.

## How to propose a change

1. For anything bigger than a typo, open an issue first so we can agree on it.
2. Make a branch from `main`, for example `add-chunky-config`.
3. Keep each pull request to one small change.
4. Fill in the pull request template, including how you tested it.
5. Log every pack change in `CHANGELOG.md` under "Unreleased".

## Rules for mod lists

- Pin every mod to an exact version. Never write "latest".
- Link to the official download page (Modrinth or CurseForge). Never commit `.jar`, `.zip` or `.mrpack` files.
- Check the mod's license before adding it and write it in the License column.
- Put each mod in the right list: client-only, both, or server-only.
- Test pack changes on a copy of your client and a local test server before they reach a live server.

## Privacy

This repo is public and git history is permanent. Never commit real names, email addresses, server addresses or IPs, world saves, logs, screenshots, `servers.dat`, `options.txt` or launcher instance files. Commit under your GitHub username and your GitHub noreply email:

```
git config user.name "YOUR-GITHUB-USERNAME"
git config user.email "ID+YOUR-GITHUB-USERNAME@users.noreply.github.com"
```

You can find your noreply address on GitHub under Settings, Emails.

## Checks

CI runs exactly this command on every pull request. Run it locally before you push (on Windows, use Git Bash):

```
bash scripts/check.sh
```

It fails if the repo contains mod files or personal game data, if any text file has an em dash, or if a mod list row has no exact version.

## Code of conduct

Everyone taking part agrees to the [Code of Conduct](CODE_OF_CONDUCT.md).
