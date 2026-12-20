# AGENTS.md

ghostty-rs (repo autistic-computer/ghostty-rs) is a file-for-file Rust port of the Ghostty
terminal, currently at upstream revision 93967b7.

## Context

- Its main job is to be the terminal engine a host application links: built with the `lib-vt`
  feature it exports the same `ghostty_*` C API as the Zig libghostty-vt it replaces, including
  the additions to that API (screen clones, row cell copies, render state clips, trimmed row
  copies, spare-page reuse).
- Read `PORTING.md` before changing ported code: every Zig file has a Rust counterpart at the
  mirrored snake_case path, names follow the Zig ones, and tests are ported alongside.
- [Commands and checks](knowledge/playbooks/checks.md) has the builds, the tests, the comparison
  against the Zig engine and the benchmarks. Read it before you hand a change back.

## Scope

- Behavior must match the Zig engine.
- `include/` must stay identical to the headers of the Zig reference checkout.
- Ported files keep upstream's comments, so the shared no-comments rule does not apply to them.
