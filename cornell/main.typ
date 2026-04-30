#import "cfg.typ": *

#set page(
  margin: (x: 0pt, y: 0pt), 
)

#set par(justify: true)


/// first page
//
//

#let first_title = [My first page]

#let first_date = [01-01-2000]

#let first_cues = {
  $sin^(2) (x) + cos^(2) (x) = 1$; linebreak()

  $1 - sin^(2) (x) = cos^(2) (x)$; linebreak()

  $1 - cos^(2) (x) = sin^(2) (x)$
}

#let first_notes = lorem(300)

#let first_summary = lorem(120)

#cornell-page(
  title: first_title,
  date: first_date,
  cues: first_cues,
  notes: first_notes,
  summary: first_summary
)

#pagebreak()

#let second_title = [My second page]

#let second_date = [02-01-2000]

#let second_cues = {
  $ x = (-b plus.minus sqrt(b^(2) - 4a c))/(2a) $
}

#let second_notes = lorem(240)

#let second_summary = lorem(100)


#cornell-page(
  title: second_title,
  date: second_date,
  cues: second_cues,
  notes: second_notes,
  summary: second_summary
)



