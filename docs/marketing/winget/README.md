# winget manifest for Nab 0.2.1

Ready for Pablo to submit to [microsoft/winget-pkgs](https://github.com/microsoft/winget-pkgs). Nothing has been
submitted, forked or opened outside this repository.

## What is here

`manifests/p/PuenteDigital/Nab/0.2.1/`, the path it must have in winget-pkgs:

| File | Type |
|---|---|
| `PuenteDigital.Nab.yaml` | version |
| `PuenteDigital.Nab.locale.en-US.yaml` | defaultLocale |
| `PuenteDigital.Nab.installer.yaml` | installer |

- **Schema:** 1.28.0, the version the winget-pkgs pull request template asks for ("Manifest conforms to the 1.28
  schema"), with field rules from
  [doc/manifest/schema/1.28.0](https://github.com/microsoft/winget-pkgs/tree/master/doc/manifest/schema/1.28.0)
  (`version.md`, `defaultLocale.md`, `installer.md`). Read 28 Nov 2026.
  Note that Microsoft's [manifest page on Learn](https://learn.microsoft.com/en-us/windows/package-manager/package/manifest)
  still shows 1.12.0 examples, and recent merged manifests made with wingetcreate 1.12 (for example
  Microsoft.PowerToys 0.102.3101) use 1.12.0. 1.28.0 is what the template names, so it is used here.
- **Asset:** `nab.exe` from the [v0.2.1 release](https://github.com/puente-digital-uk/nab/releases/tag/v0.2.1),
  declared as `InstallerType: portable`, x64. Nab is a single exe with no installer, which is exactly what winget's
  portable type is for (winget copies it, adds a `nab` command and an uninstall entry). `nab.zip` would also work
  (zip + nested portable) but adds nothing.
- **SHA256:** `92652DD17ED23B17D57BE1AA0C9A9D320DC307B3A4A1B5245DC67ABA5BFFFA69`, computed on 28 Nov 2026 from the
  downloaded file, and identical to the release's `SHA256SUMS.txt` and the digest GitHub shows for the asset.
- **Validation:** `winget validate --manifest .` with winget v1.29.380 on this PC: *Manifest validation succeeded.*
  Not done: `winget install --manifest` (it needs the local-manifest setting switched on as admin and would install
  Nab on this PC). Pablo does that in step 3.
- No existing package has the id `PuenteDigital.Nab` or the moniker/command `nab` (checked with `winget search`).

## Blockers and risks, honestly

1. **Unsigned exe.** `nab.exe` has no Authenticode signature (`Get-AuthenticodeSignature`: NotSigned). winget-pkgs
   does not require signing for an exe, but every submission goes through an antivirus scan, and an unsigned new
   binary is more likely to be flagged (labels `Binary-Validation-Error` or `Validation-Defender-Error`; see the
   [policies](https://learn.microsoft.com/en-us/windows/package-manager/package/windows-package-manager-policies)).
   If Defender flags it, submit the file to Microsoft for analysis as the docs say, then ask for a re-run.
2. **SmartScreen.** Installing through winget downloads the file directly, so users usually do not see the browser
   warning, but the exe still has no reputation. Signing (SignPath, see `msix/STORE.md`) is the real fix.
3. **Pre-release on GitHub.** v0.2.1 is marked pre-release. winget has no concept of the GitHub flag and documents no
   rule against beta versions, so it should not block the PR; moderators can still ask. Version `0.2.1` is valid.
4. **Release notes show an empty SHA-256.** The v0.2.1 release body reads "SHA-256 of `nab.exe`: ``". Cause, found
   while preparing this: CI writes `SHA256SUMS.txt` with Windows line endings, and the release job's
   `grep ' nab.exe$'` on Linux never matches `nab.exe\r`. The same notes also print the escape `\u2014` as literal text instead of a dash. Not fixed
   here (this PR is docs only); worth a small CI fix before the next tag, since winget moderators and users compare
   the hash against the release page. `SHA256SUMS.txt` itself is correct.
5. **Silent install requirement.** winget requires silent installs; a portable exe has no installer, so this is met.
6. **Microsoft CLA.** The first PR to winget-pkgs asks you to sign the Contributor License Agreement (a bot comment;
   one click).

## Steps for Pablo

Do these from your own GitHub account. About 20 minutes the first time.

1. **Fork** https://github.com/microsoft/winget-pkgs (button top right). It is a very large repo: do not clone it whole.
2. **Clone only what you need** (PowerShell):
   ```powershell
   git clone --filter=blob:none --no-checkout https://github.com/<your-account>/winget-pkgs.git
   cd winget-pkgs
   git sparse-checkout set manifests/p/PuenteDigital
   git checkout -b PuenteDigital.Nab-0.2.1
   ```
3. **Copy and test the manifests:**
   ```powershell
   Copy-Item -Recurse <path-to-nab>\docs\marketing\winget\manifests\p\PuenteDigital manifests\p\
   winget validate --manifest manifests\p\PuenteDigital\Nab\0.2.1
   # optional local install test (run once as admin first: winget settings --enable LocalManifestFiles)
   winget install --manifest manifests\p\PuenteDigital\Nab\0.2.1
   winget uninstall --id PuenteDigital.Nab
   ```
   Or test in Windows Sandbox with `Tools\SandboxTest.ps1` from the winget-pkgs repo.
4. **If a newer Nab release exists by then**, update `PackageVersion`, the folder name, `InstallerUrl`,
   `InstallerSha256` (`Get-FileHash nab.exe`), `ReleaseDate` and `ReleaseNotes` first. Once the first version is in,
   `wingetcreate update PuenteDigital.Nab --version <v> --urls <url>` does this for you.
5. **Commit and push:**
   ```powershell
   git add manifests/p/PuenteDigital
   git commit -m "New package: PuenteDigital.Nab version 0.2.1"
   git push -u origin PuenteDigital.Nab-0.2.1
   ```
6. **Open the pull request** against `microsoft/winget-pkgs` `master`, title
   `New package: PuenteDigital.Nab version 0.2.1`, and tick the template's checklist (CLA, one manifest only,
   validated, tested, 1.28 schema).
7. **Watch the PR.** The validation pipeline adds labels; fix anything it flags. After it merges, `winget install
   PuenteDigital.Nab` works once the winget source index refreshes. Add that line to the README and landing page then.

Optional later: once the Store listing is live, the Store version is already installable through winget's `msstore`
source (`winget install 9P646W2RB06D`); the community manifest stays useful for the unsigned GitHub build.
