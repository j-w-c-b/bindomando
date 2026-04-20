union tag_no_fields;

union tag_predeclared_with_fields;

union tag_predeclared_with_fields {
    int field;
};

union tagged_with_fields {
    int field;
};

union tagged_with_tagged_field {
    union tagged_with_tagged_field *ptr;
};

union tagged_with_inline_enum_field {
    enum { big, small } size;
};

union tagged_with_inline_fn_ptr {
    int (*fun)(union tagged_with_inline_fn_ptr *arg);
};

union tagged_with_inline_union {
    union {
        int array[2];
    } nested_with_array;
};

union tagged_with_everything {
    int field;
    enum { big2, small2 } size;
    int (*fun)(union tagged_with_inline_fn_ptr *arg);
    union {
        int array[2];
    } nested_with_array;
    union tagged_with_inline_union nested_by_tag;
};

typedef union {
    int field;
} anonymous_union_typedef;

typedef union tagged_with_typedef_tag {
    int field;
} tagged_with_typedef_typedef;

union tagged_with_typedef_predeclared {
    int field;
};
typedef union tagged_with_typedef_predeclared then_typedefed;

union tag_declared_then_typedef_then_fields;
typedef union tag_declared_then_tyedpef_then_fields
    tag_declared_then_tyedpef_then_fields_typedef;
union tag_declared_then_typedef_then_fields {
    int field;
};
