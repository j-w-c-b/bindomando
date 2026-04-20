struct tag_no_fields;

struct tag_predeclared_with_fields;

struct tag_predeclared_with_fields {
    int field;
};

struct tagged_with_fields {
    int field;
};

struct tagged_with_tagged_field {
    struct tagged_with_tagged_field *ptr;
};

struct tagged_with_inline_enum_field {
    enum { big, small } size;
};

struct tagged_with_inline_fn_ptr {
    int (*fun)(struct tagged_with_inline_fn_ptr *arg);
};

struct tagged_with_inline_struct {
    struct {
        int array[2];
    } nested_with_array;
};

struct tagged_with_everything {
    int field;
    enum { big2, small2 } size;
    int (*fun)(struct tagged_with_inline_fn_ptr *arg);
    struct {
        int array[2];
    } nested_with_array;
    struct tagged_with_inline_struct nested_by_tag;
};

typedef struct {
    int field;
} anonymous_struct_typedef;

typedef struct tagged_with_typedef_tag {
    int field;
} tagged_with_typedef_typedef;

struct tagged_with_typedef_predeclared {
    int field;
};
typedef struct tagged_with_typedef_predeclared then_typedefed;

struct tag_declared_then_typedef_then_fields;
typedef struct tag_declared_then_tyedpef_then_fields
    tag_declared_then_tyedpef_then_fields_typedef;
struct tag_declared_then_typedef_then_fields {
    int field;
};
