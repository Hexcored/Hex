# HEXCORE JB — Full Source Port Kit

This kit is built around the existing `Hexcore-PS4-browser.zip` project found in your ChatGPT Library. It includes that project's browser UI and diagnostics, plus a Windows PowerShell port script.

## Install the full upstream source into HEXCORE

1. Extract this ZIP on a Windows PC.
2. Open PowerShell in the extracted `HEXCORE-JB-PORT-KIT` folder.
3. Run:

   `powershell -ExecutionPolicy Bypass -File .\port\PORT-ALL-SOURCE.ps1`

4. The script downloads the public `hit2345/Peabl` repository archive, checks for all 24 expected upstream files, and creates `HEXCORE-JB` in the current directory (or the path supplied with `-Destination`).

The resulting project keeps:
- A complete untouched copy of upstream files in `upstream-original/`.
- A working copy of upstream runtime files at the project root.
- Your prior HEXCORE browser UI backed up in `hexcore-ui-backup/`.
- HEXCORE branding injected as separate CSS/JS assets, without editing exploit modules.

## Important status / accuracy

The script does not fabricate missing payloads. It verifies that the upstream archive contains the expected file list before copying anything. The upstream project README describes its own kernel exploit stages as in progress/pending; a complete file set is not proof that the chain works on a physical PS4. This kit does not contain a GoldHEN 14.04 payload or claim GoldHEN 14.04 compatibility.

Upstream source: https://github.com/hit2345/Peabl

Review upstream credits and licensing before publishing or redistributing a modified copy. No physical-console test is performed by this kit.
