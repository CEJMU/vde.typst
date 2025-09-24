#let conf(
  title: "Title",
  authors: "Authors",
  affiliations: "Affiliation",
  email: "Email",
  abstract: "Abstract",
  doc
) = {

  set page(
    paper: "a4",
    margin: (
      top: 2cm,
      left: 2cm,
      right: 2cm,
      bottom: 2.5cm,
    ),
  )

  set columns(gutter: 12pt)

  set text(
    font: "Times New Roman",
    size: 10pt
  )

  set par(
    first-line-indent: 0pt,
    justify: true,
  )

  // Bibliography:
  set bibliography(style: "ieee")

  // Headings:
  set heading(numbering: "1.1.1")
  show heading.where(level: 1): set text(size: 14pt)
  show heading.where(level: 2): set text(size: 12pt)
  show heading.where(level: 3): set text(size: 10pt)

  // Tables:
  show table: set par(justify: false)
  show table.cell.where(y: 0): strong
  set table(
    stroke: (x, y) => {
      (top: 0.7pt + black)
      (bottom: 0.7pt + black)
    },
    align: (x, y) => (
      if x > 0 { center }
      else { left }
    )
  )

  // Header and Document:
  text(size: 16pt, weight: "bold", title)
  v(0pt)
  for (author) in (authors) {
    author.name + super[#author.affiliation] + if author != authors.last() { ", " } else { "" }
  }
  linebreak()
  for(affiliation) in (affiliations) {
    super[#affiliation.id] + " " + affiliation.name + if affiliation != affiliations.last() { ", " } else { "" }
  }
  linebreak()
  email
  [
    #v(0.25cm)

    #text(size: 14pt, [*Abstract*])

    #abstract

    #v(0.75cm)

    #columns(2,doc)
  ]
}