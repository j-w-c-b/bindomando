#include "generator.h"
#include <ctype.h>
#include <stdalign.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <wchar.h>
#include <wctype.h>

int main(int argc, char *argv[static argc])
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

    fputs("open Ctypes\n", fp);
    fputs("open Ctypes_std_views\n", fp);
    fputs("\n", fp);

    define_abstract_type(mbstate_t, "mbstate_t");
    define_type(wchar_t);
    define_type(wctype_t);
    define_type(wint_t);

    fclose(fp);

    return 0;
}
