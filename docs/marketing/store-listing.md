# Microsoft Store listing: Nab: Copy Text from Screen

Draft for Pablo to check and paste into Partner Center (App ID 9P646W2RB06D, Store listing, English (United Kingdom),
then the same text for English (United States)). It replaces the description in [`msix/listing.md`](../../msix/listing.md)
for the free submission; the certification notes, licence terms and support fields in that file stay as they are.

Everything here describes what the free app does today (v0.2.1). Nothing about Nab Pro: it is not in submission 1
and the listing must not promise it.

## Field limits

Read on 28 Nov 2026 from Microsoft's Partner Center docs:

- [Add and edit Store listing info (MSIX)](https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/add-and-edit-store-listing-info) (page dated 5 Jun 2025, updated 24 Aug 2026)
- [Screenshots, images and trailers (MSIX)](https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/screenshots-and-images) (page dated 24 Jan 2025, updated 24 Aug 2026)

| Field | Limit | This draft |
|---|---|---|
| Description | 10,000 characters, plain text | about 1,800 |
| Short description | 1,000 characters; Microsoft advises under 270, as only the first 270 show in some views. If blank, the first paragraph of the Description (up to 500) is used | about 170 |
| Product features | up to 20, each 200 characters or fewer; shown as bullets, so no bullet characters of our own | 8, all under 200 |
| What's new in this version | 1,500 characters; not shown on a first submission | about 270 |
| Screenshot captions | 200 characters or fewer each | 5, all under 200 |
| Screenshots (desktop) | 1 required, up to 10; PNG, 1366 x 768 or larger (4K supported), up to 50 MB | 5 planned |
| Trailer | MP4 or MOV, 1920 x 1080, up to 2 GB, 60 seconds or less recommended; needs a 1920 x 1080 PNG thumbnail and a title of 255 characters or fewer; shows at the top of the listing only with a 16:9 Super hero art image (1920 x 1080 or 3840 x 2160 PNG, no text) | 30 seconds |
| Search terms | **to check**: the pages above do not state the limit. `msix/listing.md` assumes 7 terms; check the count and per-term length in the Partner Center form itself | 7 |

## Short description

> Copy text from anything on your Windows screen. Hold Ctrl+Shift and click on any text, or drag a box. Tables paste into Excel as real cells. Free, offline, no account.

## Description

The first two lines carry the hook from the playbook (copy text from anything on screen, with one shortcut; free, local,
no account).

```text
Copy text from anything on your Windows screen: images, videos, locked PDFs, error dialogs, remote desktops.
Hold Ctrl+Shift and click on the text. It is on your clipboard. Free, offline, no account.

Nab finds the paragraph, heading, label or table cell under your pointer, works out where it starts and ends, reads it with the OCR engine built into Windows, and copies it. Hold Ctrl+Shift and drag a box instead to copy exactly what you choose.

Drag over a table in a PDF, a screenshot or a shared screen and paste it into Excel: it arrives as real rows and columns. Word and email keep the table too, and plain-text apps get tab-separated text.

Lines that only broke because the text wrapped are joined back into paragraphs, and words hyphenated across a line end are rejoined. Lists, addresses and indented code keep their line breaks.

Prefer the keyboard? Press Alt+Space: the screen freezes, each block of text lights up as you hover, and you click one or drag a box. Esc cancels. Both shortcuts can be changed.

Nothing is uploaded. Nab uses the OCR already in Windows 10 and 11, in your Windows display languages. It has no account, no analytics and no telemetry, and Nab itself never sends your screen or the text it reads anywhere.

Each copy shows an estimate of the time and steps it saved you compared with the usual route (screenshot, paste into an OCR or AI tool, wait, copy back), and Nab keeps a running total of the estimate.

A tip for numbers: at low resolution a comma and a full stop are a pixel apart. Nab repairs the common cases using the rest of the column, but if the text is small, zoom in first and check the figures that matter.

Nab sits quietly in the tray. Tick Start with Windows and the shortcut is always there.

Free, and open source (MIT): github.com/puente-digital-uk/nab. Made by Puente Digital.
```

## Product features (8)

1. Hold Ctrl+Shift and click: Nab copies the paragraph, heading, label or table cell under your pointer.
2. Hold Ctrl+Shift and drag a box to copy exactly the text you choose.
3. Tables paste into Excel as real rows and columns, from a PDF, a screenshot or a shared screen.
4. Wrapped lines are joined back into paragraphs; lists, addresses and code keep their line breaks.
5. Works on anything you can see: images, videos, scanned PDFs, error dialogs, remote desktops, any app.
6. Private and offline: uses the OCR built into Windows. No account, no analytics, no telemetry.
7. Keyboard mode: Alt+Space freezes the screen and highlights each block of text as you hover.
8. Both shortcuts can be changed, and Start with Windows keeps Nab ready in the tray.

## Search terms (7, limit to check)

OCR · copy text · screenshot to text · image to text · extract text · PDF table to Excel · text recognition

## Screenshots (5)

Take them at 1920 x 1080 (or 1366 x 768 minimum) on a plain desktop, PNG, with nothing personal on screen.

| # | What the screen shows | Caption (under 200 characters) |
|---|---|---|
| 1 | The capture overlay over a scanned PDF page: one paragraph flashing green under the pointer, the "Click on text, or drag a box · Esc to cancel" pill at the top | Hold Ctrl+Shift and click on any text. Nab finds where the paragraph starts and ends, and copies it. |
| 2 | Ctrl+Shift+drag: a box being dragged over a table in a PDF or screenshot | Drag a box over a table in a PDF, a screenshot or a shared screen. |
| 3 | Excel with that same table pasted, each value in its own cell, and the "Copied a table · 5 × 3" notification in the corner (use the real dimensions of the table you nab) | Paste into Excel and it arrives as real rows and columns. No retyping. |
| 4 | An error dialog (or a remote desktop window) with its message highlighted, next to Notepad holding the pasted text | Copy the text from an error dialog, a video, a remote desktop or any app that won't let you select. |
| 5 | Nab's own window: the two shortcuts, the time-saved counter, Start with Windows | Change the shortcuts, start with Windows, and see an estimate of the time Nab has saved you. Free, offline, no account. |

## What's new in this version

Not shown on a first submission. Use this for the first update after the listing is live, edited to match that
release's CHANGELOG entry:

```text
[Version] (beta)
- [Fix named in the certification report, if any]
- Tables from small or scanned sources: numbers misread at low resolution (1,533 read as 1.533) are repaired using the rest of the column.
- Tables: Excel no longer turns a number such as 19.8 into a date.
```

## 30-second trailer script

1920 x 1080, no voice needed (on-screen text carries it; add music if you like). Record real use, no mock-ups.
Each line is a shot, with the on-screen text in quotes.

| Time | Shot | On-screen text |
|---|---|---|
| 0:00 to 0:04 | A scanned PDF page; the cursor tries to select text and nothing highlights | "Text you can't select?" |
| 0:04 to 0:10 | Ctrl+Shift+click on a paragraph: it flashes green; cut to Ctrl+V into an email | "Hold Ctrl+Shift. Click. Paste." |
| 0:10 to 0:17 | Ctrl+Shift+drag over a table in a screenshot; paste into Excel, cells fill in | "Tables paste into Excel as real cells." |
| 0:17 to 0:22 | Quick cuts: an error dialog, a paused video frame, a remote desktop, each nabbed in one click | "Error boxes. Videos. Remote desktops." |
| 0:22 to 0:26 | Alt+Space: screen freezes, blocks light up under the hover | "Keyboard? Alt+Space." |
| 0:26 to 0:30 | Nab icon and name on a plain background | "Nab. Free, offline, no account." |

Trailer title: `Nab: copy text from anything on your screen`
Thumbnail: a 1920 x 1080 PNG of frame 0:12 (the table landing in Excel).
