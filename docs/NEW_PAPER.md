# New paper: website entry, news item, CV

Do all three every time a paper (or talk) goes public. Work in a branch or
worktree, push `main` when done (a push publishes, see the README).

## 1. Collect the facts

- Title, author order, arXiv id and date, project page. Read them from the
  project page and arXiv, not from memory:
  `curl -sL https://arxiv.org/abs/<id> | grep -o '<meta name="citation_[a-z]*" content="[^"]*"'`
- Code and dataset links only if they are public and released. Ask if unsure.
- Order is by arXiv date, newest first, on the website and in the CV.

## 2. Thumbnail GIF

```bash
tools/make_gif.sh <video> images/<slug>.gif <start> <dur>
```

- Source: the paper's teaser or project-page clip. Pick 5–8 s that show the
  idea (real → sim swipes, a robot using the asset, a scene opening up).
- 280x158, 15 fps (12 if too big), under ~800 KB. Smooth beats long.
- No burned-in captions or title cards: crop them out with the CROP argument.
- No cuts to another shot inside the clip.
- Check the `_sheet.png` it writes, then delete the sheet.

## 3. Website entry

In `index.html`, PUBLICATIONS block, copy a `<tr>` (template in the README).

- Bold your name (`<strong>Snehal Jauhri</strong>`), keep author order.
- Venue line: `<em>arXiv preprint</em>, 2026` until accepted.
- Links: `project page / arXiv`, plus `code` / `dataset` only when released.
  No video link.
- Highlight (`bgcolor="#ffffd0"`) only when asked.

## 4. News item

NEWS block, same chronological order, date = month of the arXiv release.

- Paper: `New preprint: <a href="<project page>">Full Title</a>. One short sentence!`
- Talk: `Gave an invited research talk at <Place> titled "<Title>". Slides <a href="...">here</a>.`

## 5. CV

Source: `git@github.com:sjauhri/Academic-CV-Template.git` (Overleaf syncs with
it), file `main_academic.tex`. Clone it next to this repo as
`../Academic-CV-Template`.

- Publications: copy an entry line. Format:
  `\textbf{Title} \newline Authors \newline \emph{arXiv preprint, arXiv:<id>, 2026} \vspace{0.4em} & \href{<page>}{Webpage} \newline \href{https://arxiv.org/pdf/<id>}{Paper}\\`
  Add `\newline \href{<repo>}{Code}` only for released code.
  Write umlauts as `Nie{\ss}ner`.
- Talks: Research Activities, `Invited Talks` item (first in the section),
  `<Place>, <Month Year>: `Title' (\href{...}{...})`.
- Service (associate editor etc.): Research Activities, after Peer-Review.
- Build and check:
  ```bash
  tools/build_cv.sh            # copies the PDF to data/Academic_CV_SJ.pdf
  ```
  Look at the page PNGs it prints: no half-empty page, no heading alone at a
  page bottom. Publications are one `longtable`, so they break between papers.
- Commit and push the CV repo, then commit the PDF here.

## 6. Check and publish

```bash
for u in <every new link>; do echo "$(curl -s -o /dev/null -w '%{http_code}' -L $u) $u"; done
python3 -m http.server 8765     # look at http://127.0.0.1:8765/
git add index.html images/<slug>.gif data/Academic_CV_SJ.pdf
git commit -m "Add <Paper> preprint: entry, news, CV" && git push
```
