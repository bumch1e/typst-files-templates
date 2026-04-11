
/// generate a grid bullet list
///
/// -> content
#let grid-bullet(
  /// title box
  /// content
  title: [Sección],
  /// array with the elements of bullet list
  /// array
  items: (),
) = {
  align(center)[#heading(title)]

  v(3pt)

  align(center)[
    #block(
      width: 65%

    )[
      #align(left)[
      #for item in items [
        - #item
        ]
      ]
    ]
  ]
}

/// create a content block
///
/// -> content
#let content-block(
  /// block title
  /// content
  title: [Sección],
  /// content of block
  /// content
  content,
) = {
  align(center)[#heading(title)]

  v(3pt)

  align(center)[
    #block(
      width: 90%
    )[
      #align(left)[
        #content
      ]
    ]
  ]
}

/// create the main page
///
/// -> content
#let main-page(
  /// document title
  /// content
  title: [Minuta],
  /// context of the meeting
  /// content
  meet-context: [Motivo],
  /// datetime
  /// datetime
  date: datetime(
    year: 2000,
    month: 1,
    day: 1,
    hour: 3,
    minute: 33,
    second: 00,
  ),
  /// list of meet members
  /// array
  members: (),
  /// list of last reunion topics
  /// array
  last-topics: (),
  /// list of actual topics
  /// array
  actual-topics: (),
  /// list of outstanding issues
  /// array
  issues: (),
  /// list of commentaries
  /// array
  commentaries: (),
  /// notes about meeting
  /// content
  content,
) = {
  align(center)[#text(size: 30pt, weight: "black")[#title]]
  line(length: 100%)
  grid(
    columns: (50%, 50%),
    column-gutter: 15pt,
    grid.cell[
      #let date-format = date.display("[day]/[month]/[year].")
      #let time-format = date.display("[hour]:[minute] [period].")
     
      #align(center + horizon)[
        #block[#align(left)[
          *Fecha de reunión*: #date-format \
          *Hora de reunión*: #time-format \
          *Motivo*: #meet-context \
          ]
        ] 
      ]
    ],
    grid.cell[
      = Participantes

      #v(3pt)

      #for member in members [
        - #member 
      ]
    ]
  )
  line(length: 100%)
  grid(
    columns: (50%, 50%),
    row-gutter: 15pt,
    grid.cell(
      rowspan: 2,
      content-block(title: [Notas de reunión])[#content]
    ),
    grid.cell(
      inset: (top: 25pt, bottom: 15pt))[
        #grid-bullet(title: [Temas anteriores], items: last-topics),
        #align(bottom)[#grid-bullet(title: [Temas a tratar], items: actual-topics)]
    ]
  )
  line(length: 100%)
  grid(
    columns: (50%, 50%),
    grid-bullet(title: [Pendientes], items: issues),
    grid-bullet(title: [Comentarios], items: commentaries)
  )
}
