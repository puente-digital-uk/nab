# Launch drafts

Draft for Pablo to check and send. Nothing here has been posted, scheduled or submitted, and agents never will.

Written in Pablo's voice (`agent-company/skills/pablo-writer.md`): thanks first, short lines, one honest limit, one
ask, no em dashes, no invented numbers. Everything describes the free app as it is today (v0.2.1). No Pro, no install
counts, ratings or quotes. `[...]` marks a placeholder for Pablo.

Order from the playbook: Product Hunt after the Store link is live (so people get no SmartScreen warning); Reddit with
a GIF; LinkedIn alongside.

---

## 1. Product Hunt

Limits read on 28 Nov 2026 from Product Hunt's help centre:
[Build your product page](https://help.producthunt.com/en/articles/17834537-4-build-your-product-page) (name up to 40
characters, "no taglines or emoji"; tagline up to 60; description up to 500; maker comment up to 5,000; up to 3
launch tags) and
[How to promote your launch and what to avoid](https://help.producthunt.com/en/articles/17734384-5-how-to-promote-your-launch-and-what-to-avoid)
("Never ask for upvotes", no contests tied to upvotes, no paid upvotes or extra accounts, "Ask for feedback, never for
upvotes", and don't drop a link in communities you've never posted in).

**Name** (3 characters): `Nab`

**Tagline** (46 characters): `Copy text from anything on your Windows screen`

**Launch tags (3):** Productivity · Windows · Open Source `[check the tag names Product Hunt offers]`

**Links:** `[Microsoft Store link]` (primary) · `https://github.com/puente-digital-uk/nab`

**Description** (about 390 characters):

> Hold Ctrl+Shift and click on any text on your Windows screen, and Nab copies it. It works on images, videos, scanned PDFs, error dialogs and remote desktops. Drag a box over a table and it pastes into Excel as real rows and columns. Wrapped lines are joined back into paragraphs. It uses the OCR built into Windows, so it runs offline: no account, no telemetry. Free and open source (MIT).

**Media:** the demo GIF (table from a PDF into Excel) `[record]`, the 5 Store screenshots, the 30-second video from
`store-listing.md`.

**First comment from the maker:**

> Hello everyone, and thanks for stopping by.
>
> I am Pablo, a data engineer in the UK. I run a small company, Puente Digital.
>
> I built Nab because I kept losing time on text I could not select.
> A table in a PDF, an error message in a remote session, a number in a screenshot someone sent me.
> The usual route was screenshot, paste into an OCR or AI tool, wait, copy back. Every time.
>
> With Nab you hold Ctrl+Shift and click on the text. It is on your clipboard.
> It finds where the paragraph starts and ends, so there is nothing to line up.
> Drag a box over a table and it lands in Excel as real cells.
> If you prefer the keyboard, Alt+Space freezes the screen and you pick a block.
>
> It uses the OCR engine that is already in Windows 10 and 11, so nothing leaves your PC.
> No account, no telemetry, and the free app has no network code at all. The code is on GitHub (MIT).
>
> One honest limit: it is only as good as the pixels.
> On small or scanned text a comma and a full stop can look the same, so zoom in and check the numbers that matter.
> Nab repairs the common cases using the rest of the column, but I would rather tell you than have you find out.
>
> It is a beta, so I would really value your feedback.
> What text do you most often need from your screen, and did Nab get it right?
>
> Thanks for trying it, really.
> Pablo

---

## 2. Reddit

### Self-promotion rules: NOT read, Pablo must check before posting

I could not open the rules pages: reddit.com blocks the tool used for this work, and Reddit's help centre article on
self-promotion returned 403. So the checklists below are **not verified** against the rules. Read these yourself
first, and change the post if they say otherwise:

- r/excel: https://www.reddit.com/r/excel/about/rules/ and the sidebar/wiki (look for a rule on advertising or
  self-promotion, which flair to use, and any day it is allowed)
- r/sysadmin: https://www.reddit.com/r/sysadmin/about/rules/ and the wiki (look for vendor or self-promotion rules
  and whether tools belong in a weekly thread instead of a post)
- Reddit sitewide: https://support.reddithelp.com/hc/en-us/articles/360043504051 (self-promotion and spam)

What each post includes anyway, because it is honest and most subreddits ask for it:

- Says plainly "I built this" and that it is free; no affiliate links, no tracking links.
- Leads with the problem the subreddit has, and shows it working (the GIF).
- States the limits (OCR accuracy on small text, unsigned beta exe, Windows only).
- Links the source code, so people can check it.
- Asks for feedback, not upvotes, and Pablo stays to answer comments.
- Posted from an account that takes part in the subreddit, not a new one used only for this.
- Only posted where the rules allow it; if a subreddit says "ask the mods first", message the mods first.

### r/excel

**Title:** I built a free tool that copies tables from PDFs and screenshots straight into Excel cells

**Body:**

> Hello r/excel,
>
> Thanks for reading. I built something for a problem I see here often, and I would like your honest feedback.
>
> The problem: a table you can only see. A scanned PDF, a screenshot from a colleague, a shared screen in a meeting. Retyping it, or screenshot, OCR tool, clean up, paste.
>
> Nab is a small free Windows app. Hold Ctrl+Shift, drag a box over the table, paste into Excel. It arrives as real rows and columns, and numbers come in as numbers (19.8 stays 19.8, not a date).
>
> [GIF: table from a PDF into Excel]
>
> - Ctrl+Shift+click copies a single paragraph or cell, Ctrl+Shift+drag copies a box.
> - Uses the OCR built into Windows 10 and 11. Offline, no account, nothing uploaded.
> - Free and open source (MIT): [GitHub link]
>
> The honest limit: it is only as good as the pixels. On small or scanned text a comma and a full stop are a pixel apart, so 1,533 can come back as 1.533. Nab repairs the common cases using the rest of the column, but zoom in on small text and check the figures that matter.
>
> It is a beta and the GitHub exe is not code-signed yet, so SmartScreen will warn you once (More info, Run anyway). [Or: the Microsoft Store version is signed, link.]
>
> If you try it on a real table, I would like to know where it got the layout wrong.
>
> Thanks, really.
> Pablo

### r/sysadmin

**Title:** I built a free, offline tool to copy text from any error dialog or remote session on Windows

**Body:**

> Hello r/sysadmin,
>
> Thanks for reading. I am a data engineer and I built a small tool for something that annoyed me for years: error text you cannot select. A dialog with no copy button, a console in a remote desktop or a VM, a screenshot in a ticket.
>
> Nab is a free Windows tray app. Hold Ctrl+Shift and click on the text, it is on your clipboard. Or drag a box for an exact area. Alt+Space does the same from the keyboard.
>
> [GIF: copying an error message from a dialog into a ticket]
>
> What you probably want to know first:
> - Uses Windows.Media.Ocr, the OCR engine already in Windows 10 and 11. The free app has no network code: no telemetry, no update check, no account.
> - Single exe, no installer. Settings in HKCU\Software\PuenteDigital\Nab, delete the key and the exe to remove it.
> - Built by GitHub Actions from the public tag, SHA-256 published, provenance attested (gh attestation verify nab.exe --owner puente-digital-uk). Source is MIT: [GitHub link]
> - The GitHub exe is not code-signed yet, so SmartScreen and some web filters will object. [The Microsoft Store build is signed by Microsoft: link.] [winget: once merged, `winget install PuenteDigital.Nab`]
> - It holds a low-level mouse hook while running (that is how Ctrl+Shift+click works in any app) and takes over Alt+Space, which normally opens the window menu. Both shortcuts can be changed.
>
> It is a beta. If it breaks on your setup (multi-monitor, scaling, RDP), an issue on GitHub helps a lot.
>
> Thanks for your time.
> Pablo

---

## 3. LinkedIn

> I must say, the small tools are the ones I use most.
>
> For years I lost minutes on text I could not select.
> A table in a scanned PDF. An error in a remote session. A number in a screenshot.
> Screenshot, paste into an OCR or AI tool, wait, copy back.
>
> So I built Nab, a free Windows app.
> Hold Ctrl+Shift and click on any text on your screen. It is on your clipboard.
> Drag a box over a table and it pastes into Excel as real rows and columns.
>
> It uses the OCR already in Windows, so nothing leaves your PC.
> No account, no tracking, and the code is open source.
>
> One honest limit: it reads pixels, so on small text check the numbers that matter.
>
> It is a beta, and I would really value your feedback.
> If you try it, tell me what it got wrong.
>
> [Download link: Store when live, GitHub until then]
>
> Thanks, really.
> Pablo
>
> #Excel #Windows #Productivity #OpenSource
