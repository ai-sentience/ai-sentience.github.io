#import "frontmatter.typ": orcidLogo

#let template(
  title: "Paper Title",
  subtitle: none,
  authors: (),
  affiliations: (),
  abstract: none,
  short-title: none,
  short-citation: auto,
  venue: none,
  logo: none,
  doi: none,
  heading-numbering: none,
  open-access: true,
  keywords: (),
  kind: none,
  // Back matter: a list of dicts with `title` and `content`, printed after the body.
  margin: (),
  paper-size: "a4",
  columns: 1,
  theme: blue.darken(30%),
  date: datetime.today(),
  font-face: none,
  bibliography-file: none,
  bibliography-style: "apa",
  body
) = {
  let spacer = text(fill: gray)[#h(6pt) | #h(6pt)]

  let year = if (date != none) { ", " + date.display("[year]") }
  if (short-citation == auto and authors.len() == 1) {
    short-citation = authors.at(0).name.split(" ").last() + year
  } else if (short-citation == auto and authors.len() == 2) {
    short-citation = authors.at(0).name.split(" ").last() + " & " + authors.at(1).name.split(" ").last() + year
  } else if (short-citation == auto and authors.len() > 2) {
    short-citation = [#authors.at(0).name.split(" ").last() #emph("et al.")#year]
  } else if (short-citation == auto) {
    short-citation = none
  }

  set document(title: title, author: authors.map(author => author.name))

  show link: it => text(fill: theme, it)
  show ref: it => text(fill: theme, it)

  set page(
    paper-size,
    margin: (x: 2cm, top: 2cm, bottom: 2.2cm),
    header: context {
      if here().page() == 1 {
        let left-side = (
          if kind != none { text(fill: theme, weight: "semibold", smallcaps(kind)) },
          if venue != none { venue },
        ).filter(x => x != none).join(spacer)
        let right-side = (
          if open-access { smallcaps[Open Access] },
          if doi != none { link("https://doi.org/" + doi, "doi.org/" + doi) },
        ).filter(x => x != none).join(spacer)
        set text(size: 8pt, fill: gray.darken(50%))
        grid(columns: (1fr, auto), align: (left + horizon, right + horizon), left-side, right-side)
      } else {
        set text(size: 8pt, fill: gray.darken(50%))
        align(right, (short-title, short-citation).filter(x => x != none).join(spacer))
      }
    },
    footer: context {
      set text(size: 8pt, fill: gray.darken(50%))
      grid(columns: (1fr, auto),
        if date != none { date.display("[month repr:long] [day], [year]") },
        [#counter(page).display() of #counter(page).final().first()],
      )
    },
  )

  if (font-face != none) {
    set text(font: font-face, size: 10pt)
  } else {
    set text(size: 10pt)
  }
  set par(justify: true, leading: 0.58em, spacing: 0.9em)
  set math.equation(numbering: "(1)")
  show math.equation: set block(spacing: 0.8em)
  set enum(indent: 8pt, body-indent: 6pt)
  set list(indent: 8pt, body-indent: 6pt)

  show figure.caption: set text(size: 8.5pt)
  show figure: set block(spacing: 1.1em)
  show table: set text(size: 8.5pt)

  set heading(numbering: heading-numbering)
  show heading: it => {
    set par(justify: false)
    if it.level == 1 {
      block(above: 1.3em, below: 0.6em, text(size: 10.5pt, weight: "bold", fill: theme, it))
    } else {
      block(above: 1em, below: 0.5em, text(size: 10pt, weight: "bold", style: "italic", it))
    }
  }

  // Title block
  {
    set par(justify: false, spacing: 0.6em)
    block(below: 0.7em, grid(
      columns: if logo != none { (1fr, 1.3cm) } else { (1fr,) },
      column-gutter: 12pt,
      {
        text(15pt, weight: "bold", fill: theme, title)
        if subtitle != none {
          parbreak()
          text(12pt, fill: gray.darken(30%), subtitle)
        }
      },
      ..if logo != none {
        (if type(logo) == content { logo } else { image(logo, width: 100%) },)
      },
    ))
    if authors.len() > 0 {
      block(below: 0.4em, text(10pt, authors.map(author => {
        text(weight: "semibold", author.name)
        if "affiliations" in author and author.affiliations != "" { super(author.affiliations) }
        if "orcid" in author { h(1pt); orcidLogo(orcid: author.orcid) }
      }).join(", ", last: " and ")))
    }
    if affiliations.len() > 0 {
      block(below: 0.4em, text(8pt, fill: gray.darken(40%), affiliations.map(affiliation => {
        super(affiliation.id)
        affiliation.name
      }).join("; ")))
    }
  }

  let abstracts = if (type(abstract) == content or type(abstract) == str) {
    ((title: "Abstract", content: abstract),)
  } else { abstract }

  block(width: 100%, inset: (y: 8pt), stroke: (bottom: 0.6pt + gray), above: 0.8em, below: 1.2em, {
    set text(size: 9pt)
    set par(spacing: 0.7em)
    if abstracts != none {
      for abs in abstracts {
        par[#text(fill: theme, weight: "bold", abs.title + ".") #abs.content]
      }
    }
    if keywords.len() > 0 {
      par[#text(fill: theme, weight: "bold", "Keywords.") #keywords.join(", ")]
    }
  })

  let back = {
    if margin.len() > 0 {
      v(0.6em)
      set text(size: 8.5pt)
      set par(spacing: 0.6em)
      for side in margin {
        par[#text(fill: theme, weight: "bold", side.title + ".") #side.content]
      }
    }
    if (bibliography-file != none) {
      show bibliography: set text(8pt)
      show bibliography: set par(spacing: 0.5em)
      bibliography(bibliography-file, title: text(10.5pt, fill: theme, "References"), style: bibliography-style)
    }
  }

  if columns > 1 {
    show: rest => std.columns(columns, gutter: 14pt, rest)
    body
    back
  } else {
    body
    back
  }
}
