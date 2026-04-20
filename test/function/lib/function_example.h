#include <stdbool.h>

int simple_fn(void);
int simple_fn_no_explicit_void();

int fn_with_unnamed_arg(int);
int fn_with_named_arg(int i);
int fn_with_qualified_arg(const int i);
int fn_with_pointer_arg(int *i);
int fn_with_fn_pointer_arg(int (*fn)(int));
int fn_with_string(const char *some_str);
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
