# Modified C grammar for bindomando

This file is based on Max Brunsfeld's tree-sitter grammer. For [bindomando], the goal
is to parse preprocessed code with some quirks (including retaining macro definitions and
comments). Also, some attempt is made to parse gcc/clang attributes.  These
are used to determine how pointers parameters and return values are processed to
create better bindings.
