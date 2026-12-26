# scc

**Sloc, Cloc and Code: a very fast, accurate code counter.**

`scc` counts lines of code, blank lines and comments for over 300
languages, estimates code complexity, and gives COCOMO cost estimates:

```sh
scc                         # count the current directory
scc --by-file src/          # per-file breakdown
scc -w                      # wide output with complexity per line
scc --format json -o counts.json
scc -u -a                   # unique lines of code (ULOC) and DRYness
scc --hotspots              # files ranked by complexity x git churn
scc --report                # self-contained HTML report (scc-report.html)
scc --mcp                   # run as an MCP server over stdio
```

It respects `.gitignore`, `.ignore` and `.sccignore`. Project defaults
can live in `.sccconfig`. Completions for bash, fish and zsh are
installed; run `scc --help` for every flag.

This package conflicts with `sc-controller` (a Steam Controller driver),
which also installs `/usr/bin/scc`.

**[Upstream project](https://github.com/boyter/scc)**
