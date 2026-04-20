#include "generator.h"
#include <ctype.h>
#include <setjmp.h>
#include <stdalign.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char *argv[])
{
    FILE *fp;
    if (argc < 3 || strcmp(argv[1], "-o") != 0) {
        fprintf(stderr, "Usage: %s -o FILENAME\n", argv[0]);
        exit(1);
    }

    fp = fopen(argv[2], "w");
    if (fp == NULL) {
        perror("fopen");
        exit(1);
    }

    fprintf(
        fp,
        "open Bigarray\n"
        "open Ctypes\n"
        "\n"
        "module Jmp_buf = struct\n"
        "  type t = (int, int8_unsigned_elt, c_layout) Array1.t\n"
        "  let _t : t typ = Ctypes.bigarray Array1 %zu Int8_unsigned\n"
        "  let t = view ~read:(fun p -> bigarray_of_ptr array1 %zu Int8_unsigned "
        "p)"
        "\n"
        "          ~write:(fun ba -> (bigarray_start array1 ba))\n"
        "          (ptr int)\n"
        "end\n"
        "type jmp_buf = Jmp_buf.t\n"
        "let jmp_buf = Jmp_buf.t\n",
        sizeof(jmp_buf),
        sizeof(jmp_buf)
    );

    fclose(fp);
    return 0;
}
