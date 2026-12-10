#include <stdint.h>
#include <stdio.h>
#include <string.h>

#include "fluxpinel_embed.h"
#include "kernel.h"

#ifndef SP_ONE_STRING
#error embed.cflags lacks the defines of the build
#endif

int main(int argc, char **argv) {
  if (argc > 1 && !strcmp(argv[1], "-e")) {
    char *bad[] = { "host_lib", "-e", "1", NULL };
    printf("-e: %d\n", fx_embed_init(3, bad));
    return 0;
  }
  char *args[] = { "host_lib", "--disable=frozen-string-literal", "-Itest/host_lib", "one", "two", NULL };
  if (fx_embed_init(5, args)) return 1;
  sp_FxEmbed_s_start(0);
  sp_FxEmbed_s_positional(40);
  sp_FxEmbed_s_keywords(2);
  sp_FxEmbed_s_blocks(3);
  sp_FxEmbed_s_hash_subclass(0);
  for (intptr_t i = 0; i < 3; i++) sp_FxEmbed_s_keep(i);
  sp_FxEmbed_s_churn(0);
  for (intptr_t i = 0; i < 3; i++) sp_FxEmbed_s_use(i);
  printf("end %d\n", fx_embed_end());
  return 0;
}
