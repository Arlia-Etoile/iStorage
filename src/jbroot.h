// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
// The folder this jailbreak keeps its files in: "/var/jb" for a rootless one, "" for one on the system volume, a folder with a random name
// for roothide. It is read off the path this library was loaded from.
#pragma once
#ifdef __APPLE__
struct jb_info { const char *file; void *base; const char *symbol; void *at; };
int jb_dladdr(const void *, struct jb_info *) __asm("_dladdr");
int access(const char *, int);
char *strstr(const char *, const char *);
static const char *jb_root(void) {
  static char r[1024]; static int known;
  if (known) return r;
  struct jb_info i = { 0 }; char b[1024]; b[0] = 0; int found = 0;
  if (jb_dladdr((const void *)&known, &i) && i.file && strlen(i.file) < sizeof b) {
    static const char *const in[] = { "/usr/lib/", "/Library/MobileSubstrate/", "/usr/libexec/" };
    for (unsigned k = 0; k < sizeof in / sizeof *in && !found; ++k) {
      const char *q = strstr(i.file, in[k]);
      if (q) { memcpy(b, i.file, (size_t)(q - i.file)); b[q - i.file] = 0; found = 1; }
    }
  }
  if ((!found || !b[0]) && !access("/var/jb/usr", 0)) memcpy(b, "/var/jb", 8);
  memcpy(r, b, strlen(b) + 1); known = 1;
  return r;
}
static const char *jb_path(const char *in, char *out, size_t n) { snprintf(out, n, "%s%s", jb_root(), in); return out; }
#endif
