#include "generator.h"
#include <ctype.h>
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

    fputs(
        "(** {1 Bindings for [stdio.h]} *)\n"
        "\n"
        "open Ctypes\n"
        "\n"
        "(** {2 Types} *)\n"
        "\n",
        fp
    );

    define_abstract_type(FILE, "file");
    define_abstract_type(fpos_t, "fpos_t");

    fputs(
        "\n"
        "(** {2 Constants} *)\n"
        "\n",
        fp
    );

    define_constant(int, _iofbf, _IOFBF);
    define_constant(int, _iolbf, _IOLBF);
    define_constant(int, _ionbf, _IONBF);
    define_constant(int, bufsiz, BUFSIZ);
    define_constant(int, eof, EOF);
    define_constant(int, fopen_max, FOPEN_MAX);
    define_constant(int, filename_max, FILENAME_MAX);
#ifdef _PRINTF_NAN_LEN_MAX
    define_constant(int, _printf_nan_len_max, _PRINTF_NAN_LEN_MAX);
#endif
    define_constant(int, seek_cur, SEEK_CUR);
    define_constant(int, seek_set, SEEK_SET);
    define_constant(int, seek_end, SEEK_END);
    define_constant(int, tmp_max, TMP_MAX);

    fclose(fp);
    return 0;
}
