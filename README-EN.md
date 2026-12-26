<!-- markdownlint-disable MD033 MD041 -->
<div align="center">
  <a href="https://lostsirius.github.io/tongji-course-report-latex/">
    <img src="figures/tongji-latex-readme-banner.png" width="900" alt="Project banner combining a bridge, an open book, and the LaTeX wordmark">
  </a>
  <h1>General Tongji University Course Report LaTeX Template</h1>
  <p>An unofficial Tongji University template for course papers, lab reports, design projects and fieldwork.</p>
  <p>
    <a href="https://github.com/LostSirius/tongji-course-report-latex/blob/main/docs/CHANGELOG.md"><img src="https://img.shields.io/badge/source-2.1.0-0b5cad" alt="Source version 2.1.0"></a>
    <a href="https://github.com/LostSirius/tongji-course-report-latex/actions/workflows/test.yaml"><img src="https://github.com/LostSirius/tongji-course-report-latex/actions/workflows/test.yaml/badge.svg" alt="Build status"></a>
    <a href="LICENSE"><img src="https://img.shields.io/badge/license-LPPL--1.3c-1468a0" alt="LPPL 1.3c"></a>
    <img src="https://img.shields.io/badge/engine-XeLaTeX%20%7C%20LuaLaTeX-008bce" alt="XeLaTeX and LuaLaTeX">
  </p>
  <p><strong><a href="https://github.com/LostSirius/tongji-course-report-latex/archive/refs/heads/main.zip">Download source ZIP</a></strong> · <a href="https://github.com/LostSirius/tongji-course-report-latex/releases">Releases</a> · <a href="https://lostsirius.github.io/tongji-course-report-latex/">Project site</a> · <a href="README.md">中文</a></p>
</div>

## Quick Start

1. **Keep the project together.** Upload the source ZIP to Overleaf or extract it locally. Use [`main.tex`](main.tex) as the main document.
2. **Build the example first.** In Overleaf, select XeLaTeX and compile. With TeX Live installed locally, run this command from the project root.

   ```bash
   latexmk -xelatex main.tex
   ```

   Open `main.pdf` and check that the table of contents has page numbers, the bibliography has entries and no references appear as `??`.

3. **Write your report.** Edit the [cover](sections/frontcover.tex) and [abstract](sections/00_abstract.tex), then start with the [introduction](sections/01_intro.tex). For shorter reports, remove the corresponding `\input` lines in `main.tex`.

| Cover | Flowchart and equations | Table and subfigures |
| :---: | :---: | :---: |
| [![Cover and course details](figures/preview-cover.png)](figures/preview-cover.png) | [![Methods and numbered equation](figures/preview-method.png)](figures/preview-method.png) | [![Grouped table and bar chart](figures/preview-results.png)](figures/preview-results.png) |
| [Cover source](sections/frontcover.tex) | [Methods source](sections/03_model.tex) | [Results source](sections/05_results.tex) |

Select a page to enlarge it. XeLaTeX generated these previews from the sample report. All student details and scores are placeholders.

> [!IMPORTANT]
> Follow your instructor's and school's requirements. Once you add personal information, keep your report and build artifacts out of public repositories.

## Features

- Generic Tongji-style cover, headers, and footers without a binding gutter.
- Centralized metadata through `\tongjisetup{...}`.
- Optional department, semester, and class fields that disappear when empty.
- A discipline-neutral outline suitable for STEM, medicine, humanities, social sciences, business, law, architecture, design, and arts.
- Equations, theorems, tables, figures, algorithms, source code, appendices, and cross-references.
- Replaceable examples of booktabs tables, grouped headers, a flowchart, subfigures, an algorithm, and code.
- Dependency-free `listings` by default, with optional `minted`.
- XeLaTeX and LuaLaTeX support with the TeX Live Fandol font set by default.
- Optional `biblatex + biber` and `BibTeX + gbt7714` workflows.

## Ways to Use

- **Overleaf:** download the [current main branch ZIP](https://github.com/LostSirius/tongji-course-report-latex/archive/refs/heads/main.zip), upload it as a new project, set `main.tex` as the main document, and select XeLaTeX or LuaLaTeX.
- **Local:** install TeX Live 2025+ or a corresponding MacTeX/MiKTeX release, then open the complete project root.
- **GitHub Actions:** push the project to GitHub to run the included three-platform, two-engine build matrix and download the generated PDF Artifact.

## Example Configuration

The cover uses the original monochrome table. Replace the values in [sections/frontcover.tex](sections/frontcover.tex) and keep `\MakeCover` at the end of the file. Leave the subtitle, department, semester or class empty to hide the corresponding row.

```tex
\tongjisetup{
  report-type = {Course Report},
  title       = {Report Title},
  subtitle    = {},
  school      = {School or College},
  department  = {},
  major       = {Major},
  course      = {Course Name},
  semester    = {Fall 2026},
  class       = {},
  student-id  = {Student ID},
  author      = {Name},
  instructor  = {Instructor},
  date        = {\today},
}
```

To keep personal details out of tracked files, create `sections/cover.local.tex` with only the fields you want to override. For example, use `\tongjisetup{title={My report},author={My name},student-id={Student ID}}`. Local values take precedence. Git ignores this file. Check manually shared archives and PDF author metadata for personal details.

1. Write the abstract and keywords in [`sections/00_abstract.tex`](sections/00_abstract.tex).
2. Fill [`sections/01_intro.tex`](sections/01_intro.tex) through [`sections/07_conclusion.tex`](sections/07_conclusion.tex).
3. Add references to [`bib/note.bib`](bib/note.bib). The default workflow in `main.tex` uses `biblatex + biber`.
4. Put supplementary material in [`sections/appendix.tex`](sections/appendix.tex).

Supported metadata keys include `report-type`, `title`, `subtitle`, `title-en`, `subtitle-en`, `school`, `department`, `major`, `course`, `semester`, `class`, `student-id`, `author`, `instructor`, `date`, and `logo-path`. The English title fields are retained for compatibility and do not appear on the cover. Legacy commands from version 1.x remain available.

## Class Options and Fonts

```tex
\documentclass[oneside,fullwidthstop=false,fontset=fandol,times=false,minted=false]{tongjithesis}
```

Use `twoside` for two-sided output. `fontset=fandol` is recommended for Overleaf, Linux, and cross-platform collaboration; Windows and macOS users may choose `fontset=windows` or `fontset=mac`. Set `times=true` only when Times New Roman is installed. Keep `minted=false` unless Pygments highlighting is required.

## Default Outline

1. Introduction and scope
2. Literature, theory, and materials
3. Research or practice methods
4. Analysis, experiment, or practice process
5. Results and analysis
6. Discussion
7. Conclusion
8. Appendices

The outline is only a starting point and may be freely renamed, shortened, or reordered.

The sample body includes a three-line table, a grouped header, a flowchart, side-by-side subfigures, an equation, an algorithm, and a code listing. Table captions sit above the table; figure captions sit below the figure. Place image files in `figures/` and include them with `\includegraphics[width=\linewidth]{...}`. The sample schemes and scores are placeholders and should be replaced before submission.

## Bibliography

`main.tex` enables `biblatex + biber` with `gb7714-2025`. Sample entries live in `bib/note.bib` and are cited from the text. To use traditional BibTeX instead, comment out the biblatex setup and `\printbibliography`, then enable method B. Use `gb7714-2015` when a course still requires the 2015 edition. Other disciplines may require an author-year, APA, Chicago, or IEEE style.

## Build

XeLaTeX is recommended; LuaLaTeX is also supported. pdfLaTeX is not supported.

Windows:

```bat
.\make.bat thesis
```

Linux / macOS:

```bash
make
```

**Check the build**

After compiling and before cleaning, run `python tools/check_build.py` to check for missing glyphs, unresolved references, duplicate link targets and layout overflows above 1 pt. When checking the bundled example, add `--example` to verify the front matter and Biber entries. Only the optional check requires Python 3.9+.

**Estimate text length**

Run TeXcount from the project root. The first count covers Han characters. The second counts each Han character and each other word as one unit. Both follow `\input` and exclude headings, captions and displayed equations. Ordinary text on the cover, in the abstract and in appendices may be counted. Check the course requirements and any custom macros before relying on the estimate.

| Task | Windows PowerShell | Linux / macOS |
| --- | --- | --- |
| Build with LuaLaTeX | `.\make.bat all -lualatex` | `make ENGINE=-lualatex` |
| Estimate text length | `.\make.bat wordcount` | `make wordcount` |

If the result is `INCOMPLETE`, check included files and keep `\documentclass[...]{tongjithesis}` on one line so TeXcount can parse it.

You can also build with LaTeX Workshop using `Recipe: latexmk (xelatex)`.

`minted=false` is the default and requires neither Python nor `-shell-escape`. To use Pygments highlighting, set `minted=true`, install Pygments, and explicitly enable shell escape:

```bash
# Linux / macOS
make EXTRA_LATEXMK_OPT=-shell-escape

# Windows PowerShell
$env:EXTRA_LATEXMK_OPT="-shell-escape"; .\make.bat thesis
```

## Provenance and References

This repository is a derived work based on:

- [TJ-CSCCG/TongjiThesis](https://github.com/TJ-CSCCG/TongjiThesis), from which this project's initial code and repository structure were derived.

The generalization work also consulted the public interfaces, repository organization, and documentation practices of the following projects. Apart from the upstream project above, no direct code copying from these reference projects is claimed:

- [jweihe/UCAS_Latex_Template](https://github.com/jweihe/UCAS_Latex_Template)
- [nju-lug/NJUrepo](https://github.com/nju-lug/NJUrepo)
- [tuna/thuthesis](https://github.com/tuna/thuthesis)
- [sjtug/SJTUThesis](https://github.com/sjtug/SJTUThesis)
- [stone-zeng/fduthesis](https://github.com/stone-zeng/fduthesis)

See [docs/NOTICE.md](docs/NOTICE.md) for the complete provenance, license, and modification notice.

The bridge-and-book artwork in the banner was created with assistance from an OpenAI GPT image generation model. The LaTeX wordmark was rendered with the standard `\LaTeX` typesetting command. This is an unofficial project identity, not the Tongji University seal, and must not be used to imply official endorsement.

Suggested citation:

> LostSirius. *General Tongji University Course Report LaTeX Template*, version 2.1.0, 2026.

For template research, redistribution, or derivative development, please also acknowledge the upstream `TJ-CSCCG/TongjiThesis` project.

## License

This project remains licensed under the LaTeX Project Public License 1.3c. See [LICENSE](LICENSE). Original copyright and provenance notices are preserved in the class file and [docs/NOTICE.md](docs/NOTICE.md). The modified version is maintained by LostSirius.
