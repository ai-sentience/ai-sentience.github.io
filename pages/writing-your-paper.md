---
title: Writing your paper
description: How a scholar writes and publishes an extended abstract
---

# Writing your paper

Each extended abstract lives in its own GitHub repository. [oaktree-sapling](https://scholar.nexus/oaktree-sapling/) (oak), the engine behind this journal, builds it as a website and a PDF, checks it, and publishes it.

## Your repository

1. Open the [paper template](https://github.com/ai-sentience/aiss-paper-template), click **Use this template** → **Create a new repository**, and create it under your own account. In the new repository, open **Settings** → **Pages** and set **Source** to **GitHub Actions**, so each push to `main` publishes your paper's website.
2. Write the paper there. Every push builds it and runs the journal's checks, and oak's guide to [your paper repository](https://scholar.nexus/oaktree-sapling/start/paper) shows how to preview it on your own machine.
3. When it's ready, send your repository's link to the AISS team. An editor brings it into the [ai-sentience](https://github.com/ai-sentience) organisation and reviews it in a pull request.

## What a paper needs

| | Where |
|---|---|
| Title | `title` in `myst.yml` |
| Authors | `authors` in `myst.yml` |
| Abstract | `abstract:` in the frontmatter of `index.md`, at most 300 words |
| Keywords | `keywords` in `myst.yml`, one list entry per keyword |
| Acknowledgments | `acknowledgments:` in the frontmatter of `index.md` |
| Data availability | a link to your code and data repository |
| References | `bib.bib`, cited in the text as `[@key]` |
| Thumbnail | `thumbnails/thumbnail.png`, the picture shown beside your paper in this gallery |

List what each author did under their `roles`, using the [CRediT](https://credit.niso.org/) role names, such as `conceptualization` or `writing - original draft`. [MyST's author fields](https://mystmd.org/guide/frontmatter#frontmatter-authors) lists the accepted names.

## Writing in MyST

The paper is written in [MyST markdown](https://mystmd.org/guide). If you already have a draft in another format, an LLM can usually convert it, given this page and the MyST guide. Check the result, and disclose the use as [How to submit](submission-guidelines.md#use-of-large-language-models) asks.

- [MyST guide](https://mystmd.org/guide): headings, figures, tables, equations and cross-references.
- [Citations](https://mystmd.org/guide/citations): citing entries from `bib.bib`.
- [Document parts](https://mystmd.org/guide/document-parts#parts-frontmatter): the abstract and acknowledgments in the frontmatter.

## Publishing

When the paper is ready, the editors publish it on Zenodo, which gives it a DOI, and list it in this gallery. [Publish a paper on Zenodo](https://scholar.nexus/oaktree-sapling/guide/publish) describes the steps.
