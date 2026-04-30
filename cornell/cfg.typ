#let title-block(
  title: [],
  date: [],
) = {
  grid.cell(
    colspan: 2,
    [
      #place(top + right)[#block(inset: 10pt, stroke: black)[#date]]

      #block(
        width: 100%,
        height: 10%,
        inset: (top: 30pt),
        stroke: (bottom: black)
      )[
        #align(center)[#text(size: 26pt, weight: "bold")[#title]]
      ]
    ]
  )
}


#let cues-block(
  cues: []
) = {
  grid.cell(
    align: center,
    block(
      width: 100%,
      height: 75%,
      inset: 20pt,
      stroke: (bottom: black, right: black)
    )[
      #cues
    ]
  )
}


#let notes-block(
  notes: []
) = {
  grid.cell(
    block(
      width: 100%,
      height: 75%,
      inset: 15pt,
      stroke: (bottom: black, right: black)
    )[
      #notes
    ]
  )
}


#let summary-block(
  summary: []
) = {
  grid.cell(
    colspan: 2,
    block(
      width: 100%,
      height: 15%,
      inset: 15pt,
    )[
      #summary
    ]
  )
}


#let cornell-page(
  title: [],
  date: [],
  cues: [],
  notes: [],
  summary: []
) = {
  page[
    #grid(
      columns: (1fr, 2fr),
      title-block(title: title, date: date),
      cues-block(cues: cues),
      notes-block(notes: notes),
      summary-block(summary: summary)
    )
  ]
}
