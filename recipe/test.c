#include <stdio.h>
#include <string.h>
#include <gl2ps.h>

int main(void) {
  const char *ext = gl2psGetFileExtension(GL2PS_PDF);
  printf("gl2ps %s: %s\n", ext, gl2psGetFormatDescription(GL2PS_PDF));
  return strcmp(ext, "pdf") != 0;
}
