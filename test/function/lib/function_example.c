#include "function_example.h"
#include <errno.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int simple_fn(void)
{
    return 0;
}

int simple_fn_no_explicit_void()
{
    return 0;
}

int fn_with_unnamed_arg(int i)
{
    return i + 1;
}

int fn_with_named_arg(int i)
{
    return i + 2;
}

int fn_with_qualified_arg(const int i)
{
    return (i + 3);
}

int fn_with_pointer_arg(int *i)
{
    return (*i) + 4;
}
int fn_with_fn_pointer_arg(int (*fn)(int))
{
    return (*fn)(0);
}

void fn_setting_errno(void)
{
    errno = 1;
}

int fn_lwt_preemptive(void)
{
    return 9;
}

int fn_lwt_preemptive_setting_errno(void)
{
    errno = 2;
    return 10;
}

int fn_lwt_job(void)
{
    return 11;
}

int fn_lwt_job_setting_errno(void)
{
    errno = 3;
    return 12;
}

int fn_variadic_print_format(const char *fmt, ...)
{
    va_list ap;
    int result;
    va_start(ap, fmt);
    result = vsnprintf(NULL, 0, fmt, ap);
    va_end(ap);
    return result;
}

int fn_lwt_job_variadic_print_format(const char *fmt, ...)
{
    va_list ap;
    int result;
    va_start(ap, fmt);
    result = vsnprintf(NULL, 0, fmt, ap);
    va_end(ap);
    return result;
}

int fn_lwt_preemptive_variadic_print_format(const char *fmt, ...)
{
    va_list ap;
    int result;
    va_start(ap, fmt);
    result = vsnprintf(NULL, 0, fmt, ap);
    va_end(ap);
    return result;
}

int fn_variadic_print_format_setting_errno(const char *fmt, ...)
{
    va_list ap;
    int result;
    va_start(ap, fmt);
    result = vsnprintf(NULL, 0, fmt, ap);
    va_end(ap);
    errno = 4;
    return result;
}

int fn_lwt_job_variadic_print_format_setting_errno(const char *fmt, ...)
{
    va_list ap;
    int result;
    va_start(ap, fmt);
    result = vsnprintf(NULL, 0, fmt, ap);
    va_end(ap);
    errno = 5;
    return result;
}

int fn_lwt_preemptive_variadic_print_format_setting_errno(const char *fmt, ...)
{
    va_list ap;
    int result;
    va_start(ap, fmt);
    result = vsnprintf(NULL, 0, fmt, ap);
    va_end(ap);
    errno = 6;
    return result;
}

int fn_with_enum_flag(flag f)
{
    return f;
}

int fn_with_enum_flag_setting_errno(flag f)
{
    errno = 6;
    return f;
}

flag fn_returning_enum_flag(flag f)
{
    return f;
}

flag fn_lwt_jobs_returning_enum_flag(flag f)
{
    return f;
}

flag fn_lwt_jobs_returning_enum_flag_setting_errno(flag f)
{
    errno = 7;
    return f;
}

int fn_with_string(const char *str)
{
    if (str != NULL) {
        return strlen(str);
    } else {
        return 0;
    }
}

int fn_expecting_nonnull_string(const char *p)
{
    return strlen(p);
}

int fn_with_array_arg(const int *p, size_t count)
{
    int result = 0;
    for (size_t i = 0; i < count; i++) {
        result += p[i];
    }
    return result;
}

int fn_with_array_arg_setting_errno(const int *p, size_t count)
{
    int result = 0;
    for (size_t i = 0; i < count; i++) {
        result += p[i];
    }
    errno = 8;
    return result;
}

bool fn_with_bool_array_and_string_arg(const bool *p, size_t count, const char *s)
{
    bool result = true;
    for (size_t i = 0; i < count; i++) {
        result = result && p[i];
    }

    result = result && (s != NULL);
    return result;
}
