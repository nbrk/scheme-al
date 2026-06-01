#define NK_INCLUDE_FIXED_TYPES
#define NK_INCLUDE_STANDARD_IO
#define NK_INCLUDE_STANDARD_VARARGS
#define NK_INCLUDE_DEFAULT_ALLOCATOR
#define NK_IMPLEMENTATION
#include "nuklear.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>
#include <assert.h>

bool
nkbr_begin(struct nk_context *ctx, char const *title, float x, float y, float w, float h,
		unsigned int flags)
{
	struct nk_rect rect = (struct nk_rect){x, y, w, h};

	return nk_begin(ctx, title, rect, flags);
}

