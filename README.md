# hello-seed

A trivial cohttp-eio web server used as a test target for
[`seed`](https://github.com/mtelvers/seed) — the self-updating service
supervisor built on OCurrent.

`seed` clones this repo, builds it according to `seed.sexp`, and runs the
resulting binary as a supervised child process. Bumping `version` in
`bin/main.ml` and committing produces an observable swap: the response
to `curl http://localhost:9100/` changes once seed picks up the new commit.

## Run directly

```sh
dune build
./_build/install/default/bin/hello-seed --port 8080
curl http://localhost:8080/
```

## Run under seed

```sh
seed https://github.com/mtelvers/hello-seed --branch main -- --port 9100
curl http://localhost:9100/
```

## What seed expects

A `seed.sexp` at the repo root declaring how to build and which binary to run:

```scheme
((build "dune build")
 (bin   "hello-seed"))
```
