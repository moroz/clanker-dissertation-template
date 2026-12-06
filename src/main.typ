#import "layout/template.typ": dissertation

#let cfg = toml("/dissertation.toml")

#show: dissertation.with(cfg)

// Include your chapters in order:
// #include "chapters/01-introduction.typ"
