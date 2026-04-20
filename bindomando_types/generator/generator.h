#ifndef GENERATOR_H
#define GENERATOR_H

#define define_type(s) \
    fprintf( \
        fp, \
        "\n" \
        "module %c%s = (val %s \"%s\" ~size:%zu)\n" \
        "(** OCaml bindings for the C type [%s] *)\n" \
        "\n" \
        "type %s = %c%s.t\n" \
        "(** OCaml type representing the C type [%s] *)\n" \
        "\n" \
        "let %s : %s typ = %c%s.t\n" \
        "(** OCaml value representing the C type [%s] *)\n", \
        toupper((#s)[0]), \
        ((char *)(#s)) + 1, \
        ((s) - 1) > 0 ? "unsigned_typedef" : "signed_typedef", \
        #s, \
        sizeof(s), \
        #s, \
        #s, \
        toupper((#s)[0]), \
        ((char *)(#s)) + 1, \
        #s, \
        #s, \
        #s, \
        toupper((#s)[0]), \
        ((char *)(#s)) + 1, \
        #s \
    )

#define define_constant(otype, oname, cname) \
    fprintf( \
        fp, \
        "\n" \
        "let %s : %s = %d\n" \
        "(** Constant for the C value [%s] *)\n", \
        #oname, \
        #otype, \
        cname, \
        #cname \
    )

#define define_abstract_type(ctype, ocamlname) \
    fprintf( \
        fp, \
        "\n" \
        "module %c%s = struct\n" \
        "  type t'\n" \
        "  type t = t' abstract\n" \
        "  let t : t typ = abstract ~name:{|%s|} ~size:%zu ~alignment:%zu\n" \
        "end\n" \
        "(** OCaml binding for the C [%s] type *)\n" \
        "\n" \
        "type %s = %c%s.t\n" \
        "(** Abstract type representing the C [%s] type *)\n" \
        "\n" \
        "let %s : %s typ = %c%s.t\n" \
        "(** Value representing the [%s] type *)\n", \
        toupper((ocamlname)[0]), \
        ((char *)(ocamlname)) + 1, \
        #ctype, \
        sizeof(ctype), \
        (size_t)alignof(ctype), \
        #ctype, \
        ocamlname, \
        toupper((ocamlname)[0]), \
        ((char *)(ocamlname)) + 1, \
        #ctype, \
        ocamlname, \
        ocamlname, \
        toupper((ocamlname)[0]), \
        ((char *)(ocamlname)) + 1, \
        #ctype \
    )
#endif
