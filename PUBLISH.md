# Publish the animated Nexyra account homepage

This folder is ready for the **public GitHub repository**:

`nexyra-builds/nexyra-builds`

This is a GitHub **user-account** profile, which requires `README.md` at the
repository root. The old `.github/profile/README.md` method is for GitHub
organizations and does not show as the user homepage.

## 1. Create the correct repository

Visit https://github.com/new and create:

- **Owner:** `nexyra-builds`
- **Repository name:** `nexyra-builds`
- **Visibility:** Public

You can leave initialization unchecked. If you already created the correct
repository, skip this step.

## 2. Publish from Ubuntu using your working Nexyra SSH alias

Unzip this archive into a local folder. From that folder, run:

```bash
./scripts/install-into-checkout.sh ~/Downloads/nexyra-public-homepage
```

The script clones the correct repository if needed (after it exists on GitHub),
checks the repository's origin, copies the root README and assets, and stages the
files; it does NOT commit or push.

Then run:

```bash
cd ~/Downloads/nexyra-public-homepage
git config --local user.name nexyra-builds
git config --local user.email nexyra.support@pm.me
git diff --cached --stat
git commit -m "Publish Nexyra animated account homepage"
git push -u origin HEAD
```

Visit https://github.com/nexyra-builds .

## 3. Remove the obsolete `profile/` directory from the OLD `.github` repo

This is OPTIONAL cleanup of the old repository. It is not the repo that GitHub
uses for this user-account homepage.

```bash
cd ~/Downloads/nexyra-org-profile
git remote -v
git rm -r --ignore-unmatch profile
git commit -m "Remove obsolete organization-profile directory"
git push
```

Do not perform the cleanup in a different checkout unless you verify its remote.

## 4. Important

- Do not push these files back to `nexyra-builds/.github` expecting a user homepage.
- The root README and `assets/` must remain at the same level.
- The GIF animations are stored in the repo and work without any external service.
- The optional product-page READMEs from the original kit are intentionally omitted.
- This package does not contain credentials, SSH keys, or source code for the apps.
