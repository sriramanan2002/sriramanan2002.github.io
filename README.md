# Personal site: Sriramanan Navaneetha Krishnan

Live at **https://sriramanan2002.github.io**. Plain HTML + CSS, no build tools, hosted free on GitHub Pages.

## Files

| File | What it is |
|---|---|
| `index.html` | The whole website (all text lives here) |
| `assets/css/style.css` | Colours, fonts, spacing (theme settings at the top) |
| `resume-src/resume.html` | Source of the resume PDF |
| `assets/Resume-Sriramanan-N.pdf` | The resume PDF the site links to (generated, don't edit) |
| `build-resume.sh` | Rebuilds the PDF from `resume-src/resume.html` |

## The edit loop (every change)

1. Open the file in a text editor (VS Code, or TextEdit in plain-text mode).
2. `Cmd + F` for the section name, e.g. `SECTION: EXPERIENCE`.
3. Make the change and save.
4. Preview: open `index.html` in a browser and refresh.
5. Publish:
   ```bash
   cd ~/personalSite
   git add .
   git commit -m "Describe the change"
   git push
   ```
   The live site updates in about 1 minute.

## Common changes

**Add a new job / internship:** in `index.html`, find `SECTION: EXPERIENCE`, copy the TEMPLATE from the comment, paste it *above* the newest job, fill it in. Do the same in `resume-src/resume.html`, then run `./build-resume.sh`.

**Add a project:** find `SECTION: PROJECTS`, copy the TEMPLATE, paste inside `<div class="grid3">`.

**Add a skill:** find `SECTION: SKILLS`, add `<li>New skill</li>` inside the right list.

**Add an award or publication:** find `SECTION: EDUCATION + AWARDS`, copy one `<li>…</li>`.

**Update thesis status:** find `SECTION: RESEARCH`, change `In progress` and add results.

**Change email / LinkedIn / resume link:** links appear in both the hero and contact sections. Use Find & Replace (`Cmd + Option + F` in VS Code) to change all at once.

**Change colours:** edit the variables at the top of `assets/css/style.css` (`--slate` is the main accent).

**Update the resume PDF:** edit `resume-src/resume.html`, then:
```bash
./build-resume.sh
```
It tells you if the resume goes over one page.

## Rules to keep it safe

- **Micron work:** no tool names, numbers, graphs or recipes (confidentiality).
- **Thesis data:** check with Prof. Lin before posting unpublished results.
- **Phone number:** keep it off the site and the public PDF.
- Every `<tag>` you open must be closed `</tag>`. If the layout breaks after an edit, the last thing you pasted is missing a closing tag.
- Made a mess? `git checkout -- index.html` restores the last committed version.
