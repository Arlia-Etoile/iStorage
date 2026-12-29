// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
// What Files must leave as it is: what iOS starts from. The Android folders below /private/var/idroid are the exception.
#pragma once
#define ANDROID "/private/var/idroid/android"
static int under(const char *p, const char *d) { size_t n = strlen(d); return !strncmp(p, d, n) && (!p[n] || p[n] == '/'); }
static int bootPath(const char *p) { static const char *const l[] = { "/System", "/usr", "/bin", "/sbin", "/Applications", "/Library", "/Developer", "/cores", "/dev", "/private/preboot", "/private/etc", "/private/xarts", "/private/var/idroid" };
  if (!strcmp(p, "/") || !strcmp(p, "/private")) return 1; if (under(p, ANDROID)) return 0; for (unsigned i = 0; i < sizeof l / sizeof *l; ++i) if (under(p, l[i])) return 1; return 0; }
