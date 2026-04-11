#import "cfg.typ": *

#set par(justify: true)
#set text(lang: "es")

#let title = [Acta de reunión]
#let date = {
  datetime(
    year: 2026,
    month: 4,
    day: 10,
    hour: 19,
    minute: 33,
    second: 00,
  )
}
#let meet-context = [Proyecto]
#let members = ([member 1], [member 2], [member 3], [member 4], [member 5])
#let actual-topics = ([topic 1], [topic 2], [topic 3])
#let last-topics = ([topic 1], [topic 2], [topic 3])
#let issues = ([issue 1], [issue 2], [issue 3])
#let commentaries = ([comm 1], [comm 2], [comm 3])

#main-page(
  title: title,
  date: date,
  meet-context: meet-context,
  members: members,
  actual-topics: actual-topics,
  last-topics: last-topics,
  issues: issues,
  commentaries: commentaries
)[
  /// notes of meeting
  #lorem(120)
]
