# Landing page: Nab on puentedigital.co.uk

Draft for Pablo to check. Copy and section structure for one page on the Puente Digital site (suggested path
`/nab`). Everything describes the free app as it is today (v0.2.1). No Pro, no numbers of users, no quotes.

Links marked `[...]` are placeholders.

---

## 1. Hero

**Headline:** Copy text from anything on your screen.

**Subhead:** Hold Ctrl+Shift and click on any text in Windows. Paste. Free, offline, no account.

**Button (the only call to action on the page):** `Download`
- Now: `https://github.com/puente-digital-uk/nab/releases/latest`
- Small line under the button: "Free for Windows 10 and 11 · beta · open source (MIT)"
- **Later:** when the Store listing is live, point the same button at the Store page
  (`https://apps.microsoft.com/detail/9P646W2RB06D`, check the link from Partner Center) and change the small line to
  "Free on the Microsoft Store". Keep it one button: the GitHub download can move to the FAQ.

**Visual:** the demo GIF (about 10 seconds): drag over a table in a PDF, paste into Excel. `[demo GIF, not recorded yet]`

## 2. Three benefits

**Text you can't select, in one click.**
Images, videos, scanned PDFs, error dialogs, remote desktops. Nab finds the paragraph under your pointer, works out
where it starts and ends, and puts it on your clipboard.

**Tables land in Excel as real cells.**
Drag a box over a table in a PDF, a screenshot or a shared screen, then paste. Rows and columns are kept.
Wrapped lines are joined back into paragraphs, so text comes out clean.

**Private by design.**
Nab uses the OCR engine built into Windows. Nothing is uploaded, and there is no account and no telemetry.

## 3. How it works

1. **Download Nab and run it.** One small file, no installer. It sits in the tray (the N near the clock).
2. **Hold Ctrl+Shift and click on any text.** It flashes green and is copied. Or hold Ctrl+Shift and drag a box
   around exactly what you want.
3. **Paste anywhere.** A notification shows what was copied and an estimate of the time it saved you.

Prefer the keyboard? Press Alt+Space: the screen freezes and each block of text lights up as you hover.
Both shortcuts can be changed in Nab's window.

## 4. Privacy line

> Nab doesn't collect, store or send anything about you. The picture of your screen and the text exist only in memory
> on your PC and are discarded as soon as the copy is done. Nab never sends your screen or the text it reads anywhere, and the GitHub download
> has no network code at all.
> [Privacy policy](https://github.com/puente-digital-uk/nab/blob/main/PRIVACY.md)

## 5. FAQ (5)

**Is it really free?**
Yes. Everything on this page is free, and the code is open source under the MIT licence on
[GitHub](https://github.com/puente-digital-uk/nab).

**Does it send my screen anywhere?**
No. Nab reads the text with the OCR engine built into Windows 10 and 11. Nothing is uploaded, there is no account,
no analytics and no crash reporting.

**Windows warned me when I ran it. Is it safe?**
The GitHub download isn't code-signed yet, so SmartScreen may say it "prevented an unrecognised app from starting".
Click **More info**, then **Run anyway**. You can check the file first: its SHA-256 is in the release, and
`gh attestation verify nab.exe --owner puente-digital-uk` proves it was built from the public source.
A Microsoft Store version, signed by Microsoft, is on the way.

**Which languages does it read?**
The languages installed as Windows display languages on your PC.

**How accurate is it with numbers?**
Good on clear text. At low resolution a comma and a full stop are a pixel apart, so Nab repairs the common cases using
the rest of the column. If the text is small, zoom in before you nab it, and check the figures that matter.

## 6. Footer line

Made by Puente Digital. We build governed, AI-ready data platforms on Microsoft Fabric and Databricks for UK
organisations.
`[link to the Puente Digital home page]`

---

### Notes for building the page

- One call to action only: the hero `Download` button. Repeat the same button at the bottom if the page is long, but
  no second destination (no "Buy me a coffee" or contact form on this page).
- Page title: `Nab: copy text from anything on your screen | Puente Digital`
- Meta description (under 160 characters): `Hold Ctrl+Shift and click on any text in Windows to copy it. Tables paste into Excel as real cells. Free, offline, no account.`
- When the Store link goes live, also update the README *Install* section and `msix/STORE.md` step 5 (the playbook's
  "done when").
