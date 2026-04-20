#include <ctype.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "generator.h"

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
        "(** {1 Bindings for [stdint.h]} *)\n"
        "\n"
        "open Ctypes\n"
        "open Ctypes_std_views\n"
        "\n"
        "(** {2 Types} *)\n",
        fp
    );

    define_type(int_least8_t);
    define_type(int_least16_t);
    define_type(int_least32_t);
    define_type(int_least64_t);
    define_type(int_fast8_t);
    define_type(int_fast16_t);
    define_type(int_fast32_t);
    define_type(int_fast64_t);
    define_type(intmax_t);
    define_type(uint_least8_t);
    define_type(uint_least16_t);
    define_type(uint_least32_t);
    define_type(uint_least64_t);
    define_type(uint_fast8_t);
    define_type(uint_fast16_t);
    define_type(uint_fast32_t);
    define_type(uint_fast64_t);
    define_type(uintmax_t);

    fclose(fp);
    return 0;
}
