(lang dune 3.20)
(using ctypes 0.3)
(using dune_site 0.1)
(using directory-targets 0.1)

(version 0.1)
(maintenance_intent "(latest)")

(name bindomando)

(generate_opam_files true)

(source
 (github j-w-c-b/bindomando))

(authors "Joe <jwcb.00000@gmail.com>")

(maintainers "Joe <jwcb.00000@gmail.com>")

(license MIT)

(documentation https://j-w-c-b.github.io/bindomando)

(package
 (name bindomando)
 (synopsis "Bindings generator for C libraries")
 (description "bindomando is a tool to generate ocaml bindings for c libraries.")
 (depends
  (ocaml (>= 5.1.0))
  (dune (and :build (>= 3.20)))
  (ppx_deriving :build)
  (alcotest :with-test)
  (lwt :with-test)
  (ocamlformat :dev)
  camelsnakekebab
  cmdliner
  ctypes
  ctypes-foreign
  dune-site
  fmt
  jingoo
  logs
  sexplib
  uri)
 (sites (share templates))
 (tags ("bindings" "ctypes")))
