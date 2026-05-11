; How seed should build and run this service.
; build : shell command, run in the repo root.
; bin   : name of the binary that ends up under _build/install/default/bin/.

((build "dune build")
 (bin   "hello-seed"))
