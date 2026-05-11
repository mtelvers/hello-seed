(lang dune 3.16)
(generate_opam_files true)
(name hello-seed)

(package
 (name hello-seed)
 (synopsis "Trivial cohttp-eio web server used as a seed test target")
 (depends
  (ocaml (>= 5.2.0))
  dune
  cohttp-eio
  eio_main
  fmt
  logs))
