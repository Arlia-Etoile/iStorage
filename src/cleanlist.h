// SPDX-License-Identifier: GPL-3.0-or-later
// What to clear: one list for iFile and iStorage. It is kept in one file, and in iCloud Drive as well when that is
// set up; the newer of the two counts. This header is the same in both projects.
// A place in an app's container is kept as the app and the path inside, so that it means the same on another device:
//   D:<app>/path   X:<extension>/path   G:<app group>/path   I:, T:, Y: likewise for services   or else a path from "/"
// The folder iOS keeps an app in has a random name, which changes when the app is installed again and may change with an update. It is
// never kept: the folder is looked up by its owner each time.
#pragma once
#include "fixed.h"
#include "storage_core.h"
#ifdef __APPLE__
char *realpath(const char *, char *); int mkdir(const char *, unsigned short); long time(long *);
#else
#include <time.h>
#endif

#define CL_DIR "/private/var/mobile/Library/iDroidClean"
#define CL_CLOUD "/private/var/mobile/Library/Mobile Documents/com~apple~CloudDocs"
#ifdef CL_HOST_TEST
static const char *cl_var_root = "/private/var";
#define CL_VAR cl_var_root
#else
#define CL_VAR "/private/var"
#endif

#define CL_F_CACHE 1
#define CL_F_TMP   2
#define CL_F_LOG   4

static int cl_starts(const char *p, const char *d) { return !strncmp(p, d, strlen(d)); }
static int cl_ieq(const char *a, const char *b) {
  for (; *a && *b; ++a, ++b) {
    unsigned char x = (unsigned char)*a, y = (unsigned char)*b;
    if (x >= 'A' && x <= 'Z') x += 32;
    if (y >= 'A' && y <= 'Z') y += 32;
    if (x != y) return 0;
  }
  return !*a && !*b;
}
static int cl_dir_kind(const char *n) {
  if (cl_ieq(n, "cache") || cl_ieq(n, "caches")) return CL_F_CACHE;
  if (cl_ieq(n, "tmp")) return CL_F_TMP;
  if (cl_ieq(n, "log") || cl_ieq(n, "logs")) return CL_F_LOG;
  return 0;
}

// What was typed or picked, as a full path without links on the way. The last part may be a link: it is cleared itself, not what it leads to.
static int cl_real(const char *in, char out[1400]) {
  char b[1100], up[4096]; size_t n = in ? strlen(in) : 0;
  if (!n || *in != '/' || n > 1000) return 0;
  memcpy(b, in, n + 1); while (n > 1 && b[n - 1] == '/') b[--n] = 0;
  char *q = strrchr(b, '/'); if (!q || q == b || !sc_id(q + 1)) return 0;
  *q = 0; if (!realpath(b, up)) return 0;
  int w = snprintf(out, 1400, "%s/%s", up, q + 1);
  return w > 0 && w < 1010;
}

// Which places may be on the list. Never what iOS starts or signs in from, nor a folder that holds such a place.
static int cl_allowed(const char *p) {
  static const char *const in[] = {
    "/private/var/Keychains", "/private/var/keybags", "/private/var/jb", "/private/var/db",
    "/private/var/preferences", "/private/var/containers", "/private/var/root",
    "/private/var/mobile/Library/Preferences", "/private/var/mobile/Library/Accounts",
    "/private/var/mobile/Library/SpringBoard", CL_DIR, CL_CLOUD "/iFile"
  };
  static const char *const over[] = {
    "/private/var/mobile/Containers/Data/Application",
    "/private/var/mobile/Containers/Data/PluginKitPlugin",
    "/private/var/mobile/Containers/Data/InternalDaemon",
    "/private/var/mobile/Containers/Data/System",
    "/private/var/mobile/Containers/Shared/AppGroup",
    "/private/var/mobile/Containers/Shared/SystemGroup",
    "/private/var/mobile/Library/Caches",
    "/private/var/mobile/Library/Logs",
    "/private/var/mobile/Library/Mobile Documents",
    CL_CLOUD,
    "/private/var/mobile/Media",
    "/private/var/mobile/Documents",
    "/private/var/MobileAsset",
    "/private/var/tmp",
    ANDROID
  };
  if (!p || !cl_starts(p, "/private/var/") || !sc_valid(p + 13) || bootPath(p)) return 0;
  for (unsigned i = 0; i < sizeof in / sizeof *in; ++i) if (under(p, in[i]) || under(in[i], p)) return 0;
  for (unsigned i = 0; i < sizeof over / sizeof *over; ++i) if (under(over[i], p)) return 0;
  const char *r = strrchr(p, '/'); size_t l = (size_t)(r - p);
  if (l == strlen("/private/var")) return 0; // direct children of /private/var (vm, log, installd, etc.)
  if (!strcmp(r + 1, "iDroidPass")) return 0; // Files' sandbox pass stays
  if (under(p, ANDROID) && l == strlen(ANDROID)) return 0; // Android's own standard folders, themselves
  if (cl_starts(p, "/private/var/mobile/Library/") && l == strlen("/private/var/mobile/Library")) return 0; // a service's whole folder
  if (cl_starts(p, "/private/var/mobile/Containers/")) {
    const char *q = p + strlen("/private/var/mobile/Containers/");
    for (int i = 0; i < 3; ++i) { while (*q && *q != '/') ++q; if (!*q) return 0; ++q; } // q: the path inside the container
    if (!strcmp(q, "Documents") || !strcmp(q, "Library") || !strcmp(q, "SystemData") || !strcmp(q, "tmp") ||
        !strcmp(q, "Library/Caches") || !strcmp(q, "File Provider Storage") ||
        !strcmp(q, "File Provider Storage/iPhone") || !strcmp(q, "File Provider Storage/Android") ||
        !strcmp(q, SC_META) || under(q, "Library/Preferences")) return 0;
  }
  return 1;
}

// Clearing. A folder on the list is emptied and stays, a file goes. Links are never followed.
static long cl_now;
static int cl_spare(const char *n, const sc_stat *s) { (void)s; return strcmp(n, "iDroidPass") != 0; } // Files needs it to reach other apps' folders
static int cl_old(const char *n, const sc_stat *s) { // for caches/logs/tmp of apps and services that may be running
  static const char *const keep[] = {
    "Icon", "MappedImageCache", "sharedCaches", "keyboards", "containermanagerd", "mobile.installation",
    "LaunchServices", "com.apple.kbd", "chrono", ".plist", "sqlite", ".db", "cache-database",
    "-wal", "-shm", "-journal", ".lock", "akd", "AuthKit", "AppleAccount", "accountsd",
    "PassKit", "passd", "CloudKit", "financed", "coreidv", "identityservices", "com.apple.ids",
    "appstored", "itunesstored", "AppleMediaServices", "storekitd", "iDroidPass"
  };
  for (unsigned i = 0; i < sizeof keep / sizeof *keep; ++i) if (strstr(n, keep[i])) return 0;
  int t = s->st_mode & 0170000;
  return t == 0040000 || (t == 0100000 && cl_now - SC_TIME(s) > 3600);
}
static int cl_trace(const char *n, const sc_stat *s) { // /private/var/db/diagnostics unified logs
  if (SC_ISDIR(*s)) return strcmp(n, "timesync") != 0;
  if ((s->st_mode & 0170000) != 0100000) return 0;
  size_t l = strlen(n);
  return l > 8 && !strcmp(n + l - 8, ".tracev3") && cl_now - SC_TIME(s) > 600;
}

struct cl_empty_ctx { int (*pick)(const char *, const sc_stat *); };
static void cl_empty_cb(sc_node *n, sc_result *r, void *x) {
  struct cl_empty_ctx *ctx = x;
  int (*saved)(const char *, const sc_stat *) = r->pick;
  r->pick = ctx->pick;
  if (SC_ISDIR(n->st)) sc_walk(n, r, SC_FILTER, 0);
  else if (!ctx->pick || ctx->pick(n->name, &n->st)) sc_walk(n, r, SC_DELETE, 0);
  r->pick = saved;
}
static void cl_empty_rel(sc_node *b, const char *rel, int (*pick)(const char *, const sc_stat *), sc_result *r) {
  struct cl_empty_ctx ctx = { pick };
  sc_path(b, rel, 1, r, cl_empty_cb, &ctx);
}
static void cl_empty(const char *p, int (*pick)(const char *, const sc_stat *), sc_result *r) {
  sc_node b;
  if (!p || !cl_starts(p, "/private/var/") || strlen(p) > 1010 || !sc_base(&b, CL_VAR)) { r->failed++; return; }
  cl_empty_rel(&b, p + 13, pick, r);
  close(b.fd);
}

// Safe recursive scan for log/logs/tmp/cache/caches directories without following links or crossing devices.
typedef int (*cl_skip_fn)(const char *name, int depth);
struct cl_scan_ctx { int flags, max_depth; int (*pick)(const char *, const sc_stat *); cl_skip_fn skip; };
static int cl_skip_box(const char *name, int depth) {
  return depth == 0 && !strcmp(name, "File Provider Storage"); // "On My iPhone" user files
}
static int cl_skip_lib(const char *name, int depth) {
  static const char *const no[] = { "Accounts", "Preferences", "SpringBoard", "Mobile Documents", "iDroidClean", "Keychains", "Mail", "SMS", "AddressBook", "Calendar", "Notes" };
  if (depth == 0) for (unsigned i = 0; i < sizeof no / sizeof *no; ++i) if (!strcmp(name, no[i])) return 1;
  return 0;
}
static void cl_scan_walk(sc_node *n, sc_result *r, const struct cl_scan_ctx *c, int depth) {
  if (!c->flags || depth >= c->max_depth || !SC_ISDIR(n->st) || !sc_live(n)) return;
  if (!sc_enter(n)) return;
  sc_item *a = sc_list(n, r);
  while (a) {
    sc_item *next = a->next; sc_node *child = &a->n; const char *s = child->name;
    if (SC_ISDIR(child->st) && strcmp(s, SC_META) && strcmp(s, "Preferences") && (!c->skip || !c->skip(s, depth))) {
      if (cl_dir_kind(s) & c->flags) {
        int (*saved)(const char *, const sc_stat *) = r->pick;
        r->pick = c->pick;
        sc_walk(child, r, SC_FILTER, 0);
        r->pick = saved;
      } else if (depth + 1 < c->max_depth) {
        cl_scan_walk(child, r, c, depth + 1);
      }
    }
    free(a); a = next;
  }
  close(n->fd);
}
static void cl_scan_cb(sc_node *n, sc_result *r, void *x) { cl_scan_walk(n, r, (const struct cl_scan_ctx *)x, 0); }
static void cl_scan_rel(sc_node *b, const char *rel, int flags, int max_depth, int (*pick)(const char *, const sc_stat *), cl_skip_fn skip, sc_result *r) {
  if (!flags) return;
  struct cl_scan_ctx ctx = { flags, max_depth, pick, skip };
  sc_path(b, rel, 1, r, cl_scan_cb, &ctx);
}
static void cl_scan_container(const char *p, int flags, int (*pick)(const char *, const sc_stat *), sc_result *r) {
  sc_node b;
  if (!flags || !p || !cl_starts(p, "/private/var/") || strlen(p) > 1010 || !sc_base(&b, CL_VAR)) return;
  cl_scan_rel(&b, p + 13, flags, 4, pick, cl_skip_box, r);
  close(b.fd);
}
static void cl_scan_group_cb(sc_node *n, sc_result *r, void *x) {
  const struct cl_scan_ctx *c = x;
  if (!SC_ISDIR(n->st) || !sc_enter(n)) return;
  sc_item *a = sc_list(n, r);
  while (a) {
    sc_item *next = a->next; sc_node *child = &a->n;
    if (SC_ISDIR(child->st) && strlen(child->name) == 36) cl_scan_walk(child, r, c, 0);
    free(a); a = next;
  }
  close(n->fd);
}
static void cl_scan_group(sc_node *b, const char *rel, int flags, int (*pick)(const char *, const sc_stat *), sc_result *r) {
  if (!flags) return;
  struct cl_scan_ctx ctx = { flags, 4, pick, cl_skip_box };
  sc_path(b, rel, 1, r, cl_scan_group_cb, &ctx);
}

// Read-only size of the log/logs/tmp/cache/caches directories inside a container, matching cl_scan_container.
static long cl_tree_size(sc_node *n, int depth) {
  if (depth >= 64 || !sc_live(n)) return 0;
  long total = n->st.st_blocks * 512;
  if (!SC_ISDIR(n->st) || !sc_enter(n)) return total;
  sc_result dummy = { 0 };
  sc_item *a = sc_list(n, &dummy);
  while (a) {
    sc_item *next = a->next; sc_node *child = &a->n;
    if (SC_ISDIR(child->st)) total += cl_tree_size(child, depth + 1);
    else total += child->st.st_blocks * 512;
    free(a); a = next;
  }
  close(n->fd);
  return total;
}
struct cl_size_ctx { int flags, max_depth; cl_skip_fn skip; long total; };
static void cl_size_walk(sc_node *n, struct cl_size_ctx *c, int depth) {
  if (!c->flags || depth >= c->max_depth || !SC_ISDIR(n->st) || !sc_live(n) || !sc_enter(n)) return;
  sc_result dummy = { 0 };
  sc_item *a = sc_list(n, &dummy);
  while (a) {
    sc_item *next = a->next; sc_node *child = &a->n; const char *s = child->name;
    if (SC_ISDIR(child->st) && strcmp(s, SC_META) && strcmp(s, "Preferences") && (!c->skip || !c->skip(s, depth))) {
      if (cl_dir_kind(s) & c->flags) c->total += cl_tree_size(child, 0);
      else if (depth + 1 < c->max_depth) cl_size_walk(child, c, depth + 1);
    }
    free(a); a = next;
  }
  close(n->fd);
}
static void cl_size_cb(sc_node *n, sc_result *r, void *x) { (void)r; cl_size_walk(n, (struct cl_size_ctx *)x, 0); }
static long cl_container_cache_size(const char *p, int flags) {
  sc_node b;
  if (!flags || !p || !cl_starts(p, "/private/var/") || strlen(p) > 1010 || !sc_base(&b, CL_VAR)) return 0;
  struct cl_size_ctx ctx = { flags, 4, cl_skip_box, 0 };
  sc_result dummy = { 0 };
  sc_path(&b, p + 13, 1, &dummy, cl_size_cb, &ctx);
  close(b.fd);
  return ctx.total;
}

static void cl_clean_system(int cache, int tmp, int logs, sc_result *r) {
  int flags = (cache ? CL_F_CACHE : 0) | (tmp ? CL_F_TMP : 0) | (logs ? CL_F_LOG : 0);
  if (!flags) return;
  sc_node b; if (!sc_base(&b, CL_VAR)) return;
  cl_now = time(0);
  if (logs) {
    cl_empty_rel(&b, "db/diagnostics", cl_trace, r);
    cl_empty_rel(&b, "log", cl_old, r);
    cl_empty_rel(&b, "logs", cl_old, r);
    cl_empty_rel(&b, "mobile/log", cl_old, r);
    cl_empty_rel(&b, "mobile/logs", cl_old, r);
  }
  if (tmp) {
    cl_empty_rel(&b, "tmp", cl_old, r);
    cl_empty_rel(&b, "mobile/tmp", cl_old, r);
  }
  if (cache) {
    cl_empty_rel(&b, "cache", cl_old, r);
    cl_empty_rel(&b, "caches", cl_old, r);
    cl_empty_rel(&b, "mobile/cache", cl_old, r);
    cl_empty_rel(&b, "mobile/caches", cl_old, r);
  }
  cl_scan_rel(&b, "mobile/Library", flags, 3, cl_old, cl_skip_lib, r);
  static const char *const sys_groups[] = {
    "mobile/Containers/Data/InternalDaemon",
    "mobile/Containers/Data/System",
    "mobile/Containers/Shared/SystemGroup",
    "containers/Data/System",
    "containers/Shared/SystemGroup"
  };
  for (unsigned i = 0; i < sizeof sys_groups / sizeof *sys_groups; ++i)
    cl_scan_group(&b, sys_groups[i], flags, cl_old, r);
  close(b.fd);
}

static void cl_clean_all_apps(int cache, int tmp, int logs, sc_result *r) {
  int flags = (cache ? CL_F_CACHE : 0) | (tmp ? CL_F_TMP : 0) | (logs ? CL_F_LOG : 0);
  if (!flags) return;
  sc_node b; if (!sc_base(&b, CL_VAR)) return;
  cl_now = time(0);
  static const char *const app_groups[] = {
    "mobile/Containers/Data/Application",
    "mobile/Containers/Data/PluginKitPlugin",
    "mobile/Containers/Shared/AppGroup"
  };
  for (unsigned i = 0; i < sizeof app_groups / sizeof *app_groups; ++i)
    cl_scan_group(&b, app_groups[i], flags, cl_old, r);
  close(b.fd);
}

#ifdef __OBJC__
#include <objc/message.h>
#define Z(t, o, m, ...) ((t (*)(id, SEL, ##__VA_ARGS__))objc_msgSend)((id)(o), sel_registerName(m)
static id cl_str(const char *c) { return Z(id, objc_getClass("NSString"), "stringWithUTF8String:", const char *), c); }
static const char *cl_c(id s) { return s ? Z(const char *, s, "UTF8String")) : 0; }
static unsigned long cl_count(id a) { return a ? Z(unsigned long, a, "count")) : 0; }
static id cl_at(id a, unsigned long i) { return Z(id, a, "objectAtIndex:", unsigned long), i); }

struct cl { int cache, tmp, logs; long stamp; id items; }; // items: an array that can be changed
static int cl_flags(struct cl c) { return (c.cache ? CL_F_CACHE : 0) | (c.tmp ? CL_F_TMP : 0) | (c.logs ? CL_F_LOG : 0); }
static int cl_cloud(void) { sc_node b; if (access(CL_CLOUD, 3) || !sc_base(&b, CL_CLOUD)) return 0; close(b.fd); return 1; }
static id cl_read(const char *p) { id d = Z(id, objc_getClass("NSDictionary"), "dictionaryWithContentsOfFile:", id), cl_str(p)); id i = d ? Z(id, d, "objectForKey:", id), @"items") : 0; return i && Z(BOOL, i, "isKindOfClass:", id), (id)objc_getClass("NSArray")) ? d : 0; }
static long cl_num(id d, id k, long none) { id n = d ? Z(id, d, "objectForKey:", id), k) : 0; return n && Z(BOOL, n, "respondsToSelector:", SEL), sel_registerName("longLongValue")) ? Z(long, n, "longLongValue")) : none; }
static int cl_write(id d, const char *dir) { mkdir(dir, 0755); char p[300]; snprintf(p, sizeof p, "%s/clean.plist", dir); return Z(BOOL, d, "writeToFile:atomically:", id, BOOL), cl_str(p), 1); }
static struct cl cl_load(void) {
  id a = cl_read(CL_DIR "/clean.plist"), b = cl_cloud() ? cl_read(CL_CLOUD "/iFile/clean.plist") : 0;
  long x = a ? cl_num(a, @"time", 0) : -1, y = b ? cl_num(b, @"time", 0) : -1;
  if (y > x) { a = b; cl_write(a, CL_DIR); x = y; } else if (x > y && cl_cloud()) cl_write(a, CL_CLOUD "/iFile");
  struct cl c = { cl_num(a, @"cache", 1) != 0, cl_num(a, @"tmp", 1) != 0, cl_num(a, @"logs", 1) != 0, x > 0 ? x : 0, Z(id, objc_getClass("NSMutableArray"), "array")) };
  id l = a ? Z(id, a, "objectForKey:", id), @"items") : 0;
  for (unsigned long i = 0; i < cl_count(l); ++i) {
    id e = cl_at(l, i);
    if (Z(BOOL, e, "isKindOfClass:", id), (id)objc_getClass("NSString")) && !Z(BOOL, c.items, "containsObject:", id), e))
      Z(void, c.items, "addObject:", id), e);
  }
  return c;
}
static int cl_save(struct cl c) {
  id d = Z(id, objc_getClass("NSMutableDictionary"), "dictionary")), N_ = (id)objc_getClass("NSNumber");
  void (*set)(id, SEL, id, id) = (void *)objc_msgSend; SEL s = sel_registerName("setObject:forKey:");
  long t = time(0); if (t <= c.stamp) t = c.stamp + 1;
  set(d, s, Z(id, N_, "numberWithLongLong:", long), 1), @"version");
  set(d, s, Z(id, N_, "numberWithLongLong:", long), t), @"time");
  set(d, s, Z(id, N_, "numberWithBool:", BOOL), c.cache), @"cache");
  set(d, s, Z(id, N_, "numberWithBool:", BOOL), c.tmp), @"tmp");
  set(d, s, Z(id, N_, "numberWithBool:", BOOL), c.logs), @"logs");
  set(d, s, c.items, @"items");
  int r = cl_write(d, CL_DIR); if (cl_cloud()) cl_write(d, CL_CLOUD "/iFile"); return r;
}
static int cl_has(struct cl c, id key) { return key ? Z(BOOL, c.items, "containsObject:", id), key) : 0; }
static int cl_set(id key, int on) { if (!key) return 0; struct cl c = cl_load(); if (cl_has(c, key) == on) return 1; Z(void, c.items, on ? "addObject:" : "removeObject:", id), key); return cl_save(c); }

// Containers
static const struct { char kind; const char *dir; } cl_kinds[] = {
  { 'D', "/private/var/mobile/Containers/Data/Application/" },
  { 'X', "/private/var/mobile/Containers/Data/PluginKitPlugin/" },
  { 'G', "/private/var/mobile/Containers/Shared/AppGroup/" },
  { 'I', "/private/var/mobile/Containers/Data/InternalDaemon/" },
  { 'T', "/private/var/mobile/Containers/Data/System/" },
  { 'Y', "/private/var/mobile/Containers/Shared/SystemGroup/" }
};
#define CL_KINDS 6 // the first three are apps'
static id cl_owner(const char *dir) { char p[1100]; snprintf(p, sizeof p, "%s/" SC_META, dir); id m = Z(id, objc_getClass("NSDictionary"), "dictionaryWithContentsOfFile:", id), cl_str(p)); return m ? Z(id, m, "objectForKey:", id), @"MCMMetadataIdentifier") : 0; }
void *opendir(const char *); sc_entry *cl_next(void *) __asm("_readdir");
// Calls f for every container of a kind until it answers; the answer.
static int cl_each(int k, int (*f)(const char *dir, void *c), void *c) {
  void *d = opendir(cl_kinds[k].dir); sc_entry *e; int r = 0; if (!d) return 0;
  while (!r && (e = cl_next(d))) if (strlen(e->name) == 36) { char p[400]; snprintf(p, sizeof p, "%s%s", cl_kinds[k].dir, e->name); r = f(p, c); }
  closedir(d); return r;
}
struct cl_find { const char *who; size_t n; char *out; };
static int cl_match(const char *dir, void *x) { struct cl_find *f = x; const char *o = cl_c(cl_owner(dir)); if (!o || strlen(o) != f->n || strncmp(o, f->who, f->n)) return 0; memcpy(f->out, dir, strlen(dir) + 1); return 1; }
// The place a key stands for on this device; 0 if there is none.
static int cl_path(id key, char out[1400]) {
  const char *s = cl_c(key); if (!s || strlen(s) > 1000) return 0;
  if (*s == '/') { memcpy(out, s, strlen(s) + 1); return 1; }
  if (!*s || s[1] != ':') return 0;
  const char *q = s + 2; while (*q && *q != '/') ++q;
  if (!*q || q == s + 2 || !sc_valid(q + 1)) return 0;
  struct cl_find f = { s + 2, (size_t)(q - s - 2), out };
  if (*s == 'D') {
    char who[512];
    if (f.n < sizeof who) {
      memcpy(who, f.who, f.n); who[f.n] = 0;
      id x = Z(id, objc_getClass("LSApplicationProxy"), "applicationProxyForIdentifier:", id), cl_str(who)), u = x ? Z(id, x, "dataContainerURL")) : 0;
      const char *d = u ? cl_c(Z(id, u, "path"))) : 0; char full[400]; // the one iOS uses now, should an old one still lie about
      if (d && strlen(d) < 380) { snprintf(full, sizeof full, "%s%s", cl_starts(d, "/var/") ? "/private" : "", d); if (cl_match(full, &f)) { memcpy(out + strlen(out), q, strlen(q) + 1); return 1; } }
    }
  }
  for (int k = 0; k < CL_KINDS; ++k) if (cl_kinds[k].kind == *s && cl_each(k, cl_match, &f)) { memcpy(out + strlen(out), q, strlen(q) + 1); return 1; }
  return 0;
}
static id cl_key(const char *p) {
  for (int k = 0; k < CL_KINDS; ++k) {
    size_t n = strlen(cl_kinds[k].dir) + 36;
    if (!cl_starts(p, cl_kinds[k].dir) || strlen(p) <= n || p[n] != '/') continue;
    char d[400], b[1400]; memcpy(d, p, n); d[n] = 0;
    const char *o = cl_c(cl_owner(d));
    if (o) { snprintf(b, sizeof b, "%c:%s%s", cl_kinds[k].kind, o, p + n); return cl_str(b); }
    return 0;
  }
  return cl_str(p); // 0 above: in a container whose owner can't be told
}
static void cl_item(id key, sc_result *r) { char p[1400]; if (!cl_path(key, p)) return; if (!cl_allowed(p)) { r->failed++; return; } cl_empty(p, cl_spare, r); }
static void cl_everything(struct cl c, sc_result *r) {
  cl_clean_all_apps(c.cache, c.tmp, c.logs, r);
  cl_clean_system(c.cache, c.tmp, c.logs, r);
  r->failed = 0; for (unsigned long i = 0; i < cl_count(c.items); ++i) cl_item(cl_at(c.items, i), r); // only what was asked for by name counts as failed
}
#endif
