enum {
    anon1,
    anon2 = 99,
    anon3,
};

typedef enum { tanon1 = 42, tanon2, tanon3, tanon4 } tanon;

enum tagged {
    tagged1,
    tagged2,
    tagged3,
};

typedef enum typedef_tag { ttagged1 } typedefed_enum;

enum __attribute__((flag_enum)) flag_enum {
    flag_1 = 0x1,
    flag_2 = 0x2,
    flag_3 = 0x4,
};

enum __attribute__((flag_enum)) flag_with_underlying_type : long {
    underlying_flag_1 = 0x1,
    underlying_flag_2 = 0x2,
    underlying_flag_3 = 0x3,
};
