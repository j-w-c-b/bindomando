#include <stdbool.h>
#include <stdlib.h>

int simple_fn(void);
int simple_fn_no_explicit_void();

int fn_with_unnamed_arg(int);
int fn_with_named_arg(int i);
int fn_with_qualified_arg(const int i);
int fn_with_pointer_arg(int *i);
int fn_with_fn_pointer_arg(int (*fn)(int));
void fn_setting_errno(void);
int fn_lwt_preemptive(void);
int fn_lwt_preemptive_setting_errno(void);
int fn_lwt_job(void);
int fn_lwt_job_setting_errno(void);
int fn_variadic_print_format(const char *fmt, ...)
    __attribute__((format(__printf__, 1, 2)));
int fn_lwt_job_variadic_print_format(const char *fmt, ...)
    __attribute__((format(__printf__, 1, 2)));
int fn_lwt_preemptive_variadic_print_format(const char *fmt, ...)
    __attribute__((format(__printf__, 1, 2)));
int fn_variadic_print_format_setting_errno(const char *fmt, ...)
    __attribute__((format(__printf__, 1, 2)));
int fn_lwt_job_variadic_print_format_setting_errno(const char *fmt, ...)
    __attribute__((format(__printf__, 1, 2)));
int fn_lwt_preemptive_variadic_print_format_setting_errno(const char *fmt, ...)
    __attribute__((format(__printf__, 1, 2)));

typedef enum __attribute__((flag_enum)) { e1 = 1, e2 = 2 } flag;
int fn_with_enum_flag(flag f);
int fn_with_enum_flag_setting_errno(flag f);
flag fn_returning_enum_flag(flag f);
flag fn_lwt_jobs_returning_enum_flag(flag f);
flag fn_lwt_jobs_returning_enum_flag_setting_errno(flag f);

#if __has_c_attribute(gnu::nonnull)
#define NONNULL [[gnu::nonnull]]
#else
#define NONNULL /**/
#endif

#if __has_c_attribute(gnu::null_terminated_string_arg)
#define NULL_TERMINATED_STRING_ARG(...) \
    [[gnu::null_terminated_string_arg __VA_OPT__((__VA_ARGS__))]]
#else
#define NULL_TERMINATED_STRING_ARG(...) /**/
#endif

NULL_TERMINATED_STRING_ARG()
int fn_with_string(const char *some_str);

NONNULL
NULL_TERMINATED_STRING_ARG()
int fn_expecting_nonnull_string(const char *p);

#if __has_c_attribute(gnu::access)
#define ACCESS(access_mode, ref_index, ...) \
    [[gnu::access(access_mode, ref_index __VA_OPT__(, ) __VA_ARGS__)]]
#else
#define ACCESS(access_mode, ref_index, ...) /**/
#endif

ACCESS(read_only, 1, 2)
int fn_with_array_arg(const int *p, size_t count);

ACCESS(read_only, 1, 2)
NULL_TERMINATED_STRING_ARG(3)
bool fn_with_bool_array_and_string_arg(const bool *p, size_t count, const char *str);

ACCESS(read_only, 1, 2)
int fn_with_array_arg_setting_errno(const int *p, size_t count);
