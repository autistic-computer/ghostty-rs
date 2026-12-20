<picture>
<source media="(prefers-color-scheme: dark)" srcset=".github/bird-dark.svg">
<img align="left" src=".github/bird-light.svg" width="152" height="168" alt="">
</picture>

<table>
<tr>
<td>
<samp>
---<br>
name: ghostty-rs<br>
description: ghostty in rust<br>
status: slopware<br>
license: mit<br>
version: 1.4.1<br>
---
</samp>
</td>
</tr>
</table>

<br clear="left">

ghostty-rs is a file-for-file Rust port of the Ghostty terminal.

- Every Zig file has a Rust file at the same path, with the same names and its tests.
- Built with the `lib-vt` feature it exports the `ghostty_*` C API of libghostty-vt.
- Its main job is to be the terminal engine a host application links in place of the Zig one.
- It is checked against the Zig engine: the same operation logs go through both, and every snapshot must match.
- `docs/README.md` has the build and test instructions, and `PORTING.md` the rules of the port.

<a href="https://autistic.computer"><kbd> /{&gt; autistic.computer </kbd></a>
