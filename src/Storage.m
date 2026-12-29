// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
// Settings > General > iPhone Storage: offload, storage and uninstall for each app in one row, with clearing its data or cache on a page of its
// own; where the app keeps its files (a tap opens the folder in Files), what System Data is made of with a clean button, and Apple Intelligence's models under iOS.
#import <Foundation/Foundation.h>
#include "c.h"
#include "stopapp.h"
#include "prefs.h"
#include "storage_core.h"
#include "cleanlist.h"
#pragma clang diagnostic error "-Wimplicit-function-declaration"
#pragma clang diagnostic error "-Wobjc-method-access"
#pragma clang diagnostic error "-Wincompatible-pointer-types"
typedef struct { double x, y, w, h; } Rc; typedef struct { double w, h; } Sz2; typedef struct { double t, l, b, r; } In;
@interface NSObject (Any)
-(id)autorelease; -(id)new; -(id)copy; -(long)longValue; -(unsigned long)length; -(id)stringByDeletingLastPathComponent; -(long)integerValue; -(BOOL)isEqualToString:(id)s; -(BOOL)hasPrefix:(id)s; - (BOOL)hasSuffix:(id)x; - (id)stringByDeletingPathExtension; -(id)stringWithUTF8String:(const char *)s; -(id)path; -(id)absoluteString; -(id)fileURLWithPath:(id)p isDirectory:(BOOL)d; -(id)URLWithString:(id)s;
-(id)stringByAppendingString:(id)s; -(id)stringByAppendingPathComponent:(id)s; -(id)lastPathComponent; -(id)stringByReplacingOccurrencesOfString:(id)a withString:(id)b; -(id)substringFromIndex:(unsigned long)i; -(id)componentsJoinedByString:(id)s;
-(id)array; -(id)dictionary; -(void)addObject:(id)o; -(void)removeObject:(id)o; -(BOOL)containsObject:(id)o; -(id)firstObject; -(id)allKeys; -(id)sortedArrayUsingSelector:(SEL)s; -(id)subviews; -(id)viewControllers;
-(id)preferredLanguages; -(id)bundleWithPath:(id)p; -(id)localizedStringForKey:(id)k value:(id)v table:(id)t; -(id)stringFromByteCount:(long)n countStyle:(long)s; -(id)contentsOfDirectoryAtPath:(id)p error:(id *)e; -(id)defaultManager;
-(id)standardUserDefaults; -(id)arrayForKey:(id)k; -(void)setObject:(id)o forKey:(id)k; -(id)defaultWorkspace; -(id)allInstalledApplications; -(id)localizedName; -(id)bundleIdentifier; -(id)bundleURL; -(id)dataContainerURL; -(id)groupContainerURLs; -(id)plugInKitPlugins; -(id)pluginIdentifier;
-(id)sharedApplication; -(void)openURL:(id)u options:(id)o completionHandler:(void *)b; -(id)generalPasteboard; -(void)setString:(id)s; -(id)navigationController; -(id)navigationItem; -(id)title; -(void)setTitle:(id)t; -(id)view; -(void)setView:(id)v;
-(id)initWithFrame:(Rc)r; -(Rc)frame; -(void)setFrame:(Rc)r; -(Rc)bounds; -(void)addSubview:(id)v; -(void)removeFromSuperview; -(void)bringSubviewToFront:(id)v; -(void)setBackgroundColor:(id)c; -(void)setClipsToBounds:(BOOL)b; -(id)layer; -(void)setCornerRadius:(double)r; -(void)setCornerCurve:(id)c;
-(void)setAxis:(long)a; -(void)setSpacing:(double)s; -(void)setDistribution:(long)d; -(void)setAlignment:(long)d; -(void)addArrangedSubview:(id)v; -(void)setLayoutMargins:(In)i; -(void)setLayoutMarginsRelativeArrangement:(BOOL)b; -(void)setTranslatesAutoresizingMaskIntoConstraints:(BOOL)b; -(void)setAutoresizingMask:(unsigned long)m;
-(id)topAnchor; -(id)bottomAnchor; -(id)leadingAnchor; -(id)trailingAnchor; -(id)widthAnchor; -(id)heightAnchor; -(id)contentLayoutGuide; -(id)frameLayoutGuide; -(id)constraintEqualToAnchor:(id)a constant:(double)c; -(id)constraintEqualToConstant:(double)c; -(void)setActive:(BOOL)b;
-(id)systemGroupedBackgroundColor; -(id)secondarySystemGroupedBackgroundColor; -(id)labelColor; -(id)secondaryLabelColor; -(id)tertiaryLabelColor; -(id)separatorColor; -(id)systemRedColor; -(id)systemBlueColor; -(id)preferredFontForTextStyle:(id)s; -(void)setFont:(id)f; -(void)setText:(id)s; -(void)setTextColor:(id)c; -(void)setNumberOfLines:(long)n; -(void)setLineBreakMode:(long)n;
-(void)setContentHuggingPriority:(float)p forAxis:(long)a; -(void)setContentCompressionResistancePriority:(float)p forAxis:(long)a; -(Sz2)systemLayoutSizeFittingSize:(Sz2)s withHorizontalFittingPriority:(float)h verticalFittingPriority:(float)v; -(void)setUserInteractionEnabled:(BOOL)b;
-(id)plainButtonConfiguration; -(void)setImage:(id)i; -(void)setImagePlacement:(unsigned long)p; -(void)setImagePadding:(double)p; -(void)setBaseForegroundColor:(id)c; -(id)buttonWithConfiguration:(id)c primaryAction:(id)a; -(id)buttonWithType:(long)t; -(void)setEnabled:(BOOL)b; -(void)addTarget:(id)t action:(SEL)a forControlEvents:(unsigned long)e;
-(id)systemImageNamed:(id)n; -(id)initWithImage:(id)i; -(void)setTintColor:(id)c; -(void)setContentMode:(long)m; -(id)initWithTarget:(id)t action:(SEL)a; -(void)addGestureRecognizer:(id)g; -(long)state; -(void)setHidden:(BOOL)b; -(void)setAccessibilityLabel:(id)s;
-(id)alertControllerWithTitle:(id)t message:(id)m preferredStyle:(long)s; -(id)actionWithTitle:(id)t style:(long)s handler:(void *)b; -(void)addAction:(id)a; -(void)presentViewController:(id)v animated:(BOOL)a completion:(void *)b; -(void)dismissViewControllerAnimated:(BOOL)a completion:(void *)b; -(id)initWithRootViewController:(id)v; -(id)initWithBarButtonSystemItem:(long)i target:(id)t action:(SEL)a; -(void)setRightBarButtonItem:(id)b; -(id)presentedViewController;
-(Sz2)contentSize; -(In)contentInset; -(void)setContentInset:(In)i; -(long)numberOfSections; -(long)numberOfItemsInSection:(long)s; -(id)collectionViewLayout; -(id)indexPathForItem:(long)i inSection:(long)s; -(id)layoutAttributesForItemAtIndexPath:(id)p; -(id)delegate; -(void)collectionView:(id)c performPrimaryActionForItemAtIndexPath:(id)p; -(BOOL)respondsToSelector:(SEL)s;
-(void)collectionView:(id)c didSelectItemAtIndexPath:(id)p; -(BOOL)isKindOfClass:(Class)c; -(void)setNeedsLayout; -(BOOL)isDescendantOfView:(id)v; -(BOOL)writeToFile:(id)p atomically:(BOOL)b; -(id)table; -(void)setButtonSize:(long)s; -(void)setContentInsets:(In)i; -(void)setTitleLineBreakMode:(long)m; -(id)specifiers; -(id)properties; -(id)identifier; -(id)appIdentifier; -(id)applicationProxyForIdentifier:(id)i; -(void)setTableFooterView:(id)v; -(void)deleteApp; -(BOOL)removeAllowed; -(void)removeObjectAtIndex:(unsigned long)i; -(BOOL)isHidden; -(long)cellType; -(void)demoteApp; -(void)reinstallApp; -(long)staticSize; -(BOOL)isDemotable; -(BOOL)isDemoted; -(BOOL)boolForKey:(id)k; -(void)setBool:(BOOL)b forKey:(id)k; -(void)removeObjectForKey:(id)k; -(void)pushViewController:(id)v animated:(BOOL)a; -(id)_applicationIconImageForBundleIdentifier:(id)b format:(int)f scale:(double)s; -(id)window; -(id)mutableCopy;
@end
#define C(n) ((id)objc_getClass(#n))
#define N(i, n) ((id)[(i) objectAtIndex:(n)])
void *malloc(size_t); void *calloc(size_t, size_t); void free(void *); char *strdup(const char *); int strcmp(const char *, const char *); int strncmp(const char *, const char *, size_t); int usleep(unsigned); int unlink(const char *); int rmdir(const char *); int mkdir(const char *, unsigned short); int kill(int, int); long time(long *);
int proc_listallpids(void *, int); int proc_pidpath(int, void *, unsigned); id class_createInstance(Class, size_t); void *object_getIndexedIvars(id); Class objc_allocateClassPair(Class, const char *, size_t); void objc_registerClassPair(Class); Method class_getInstanceMethod(Class, SEL); Class object_getClass(id);
struct dirent_ { unsigned long ino, off; unsigned short rec, nl; unsigned char type; char name[1024]; }; void *opendir(const char *); struct dirent_ *readdir(void *); int closedir(void *);
struct st64 { int dev; unsigned short mode, nlink; unsigned long ino; unsigned uid, gid; int rdev, pad; long t[8]; long size, blocks; char b[40]; }; int lstat(const char *, void *);
#define DIR_(m) (((m) & 0170000) == 0040000)
#define REG_(m) (((m) & 0170000) == 0100000)

#ifdef DBG
static void lg(const char *f, id a, id b, id c, long n) { FILE *o = fopen("/private/var/tmp/st.log", "a"); if (o) { fprintf(o, "%s [%s] [%s] [%s] %ld\n", f, a ? [a UTF8String] : "-", b ? [b UTF8String] : "-", c ? [c UTF8String] : "-", n); fclose(o); } }
#else
#define lg(...)
#endif
static BOOL zh;
static id str(const char *c) { return [C(NSString) stringWithUTF8String:c ? c : ""]; }
#define L(en, cn) str(zh ? cn : en)
#ifdef DBG
#define LOGID(d, t) lg("spec", d, 0, 0, t)
#else
#define LOGID(d, t)
#endif
static id cat(id a, id b) { return [a stringByAppendingString:b]; }
static id bytes(long n) { return [C(NSByteCountFormatter) stringFromByteCount:n countStyle:0]; }
static id canon(id p) { return p && [p hasPrefix:@"/var/"] ? cat(@"/private", p) : p; }
static BOOL there(id p) { struct st64 st; return p && !lstat([p UTF8String], &st); }

// Calls into C: a control's or gesture's target, and blocks for alerts. The invoke pointer is signed the way arm64e callers check it.
typedef void (*Fn)(void *ctx, id sender);
struct tap { Fn f; void *c; };
static void run(id me, SEL c, id sender) { struct tap *t = object_getIndexedIvars(me); t->f(t->c, sender); }
static id tap(Fn f, void *ctx) { static Class k; if (!k) { k = objc_allocateClassPair(objc_getClass("NSObject"), "iDroidStorageTap", 0); class_addMethod(k, @selector(run:), (IMP)Sgn((void *)run), "v@:@"); objc_registerClassPair(k); } id o = class_createInstance(k, sizeof(struct tap)); struct tap *t = object_getIndexedIvars(o); t->f = f; t->c = ctx; return o; }
struct blk { void *isa; int flags, r; void *run; void *d; Fn f; void *c; };
static void called(struct blk *b, id a) { b->f(b->c, a); }
static void *blk(Fn f, void *c) { static struct { unsigned long r, size; } d = { 0, sizeof(struct blk) }; struct blk *b = calloc(1, sizeof *b); b->isa = dlsym((void *)-2, "_NSConcreteGlobalBlock"); b->flags = 1 << 28; b->d = &d; b->f = f; b->c = c; void *p = (void *)called; PAC("pacia %0, %1" : "+r"(p) : "r"(&b->run)); b->run = p; return b; }

// Files
static long sizeOf(char *p, size_t n) { struct st64 st; if (lstat(p, &st)) return 0; long r = st.blocks * 512; if (!DIR_(st.mode)) return r; void *d = opendir(p); if (!d) return r; struct dirent_ *e;
  while ((e = readdir(d))) { size_t l = e->nl; if (!strcmp(e->name, ".") || !strcmp(e->name, "..") || n + l + 2 > 3000) continue; p[n] = '/'; memcpy(p + n + 1, e->name, l + 1); r += sizeOf(p, n + 1 + l); p[n] = 0; } closedir(d); return r; }
static long size(id path) { char *b = malloc(3100); const char *c = [path UTF8String]; size_t n = strlen(c); long r = 0; if (n < 1000) { memcpy(b, c, n + 1); r = sizeOf(b, n); } free(b); return r; }
static int failed; static long freed;

// Apps
struct app { id name, ident, bundle, data, plugs /* containers of extensions */, groups /* own: path */, gids, shared /* path */, sharedWith, mates /* the apps in sharedWith: identifier, identifiers of extensions */, misc, kin /* identifiers of extensions */; BOOL kept; };
static id apps(void) { return [[C(LSApplicationWorkspace) defaultWorkspace] allInstalledApplications]; }
static BOOL owned(id dir, id ident) { id m = [C(NSDictionary) dictionaryWithContentsOfFile:[dir stringByAppendingPathComponent:@".com.apple.mobile_container_manager.metadata.plist"]]; id i = m ? [m objectForKey:@"MCMMetadataIdentifier"] : 0; return i && [i isEqualToString:ident]; }
#define KEPTGROUP @"group.com.apple.FileProvider.LocalStorage"
static void mate(struct app *a, id o) { id i = [o bundleIdentifier]; if (!i) return; for (unsigned long j = 0; j < [a->mates count]; ++j) if ([[N(a->mates, j) firstObject] isEqualToString:i]) return;
  id m = [[C(NSMutableArray) new] autorelease], k = [[C(NSMutableArray) new] autorelease], p = [o plugInKitPlugins]; for (unsigned long j = 0; j < [p count]; ++j) if ([N(p, j) pluginIdentifier]) [k addObject:[N(p, j) pluginIdentifier]]; [m addObject:i]; [m addObject:k]; [a->mates addObject:m]; }
static struct app *lookAt(id proxy) { struct app *a = calloc(1, sizeof *a); a->ident = [[proxy bundleIdentifier] retain]; a->name = [[proxy localizedName] retain]; a->bundle = [canon([[proxy bundleURL] path]) retain]; id d = canon([[proxy dataContainerURL] path]); if (d && owned(d, a->ident)) a->data = [d retain];
  a->plugs = [C(NSMutableArray) new]; a->groups = [C(NSMutableArray) new]; a->gids = [C(NSMutableArray) new]; a->shared = [C(NSMutableArray) new]; a->sharedWith = [C(NSMutableArray) new]; a->mates = [C(NSMutableArray) new]; a->misc = [C(NSMutableArray) new]; a->kin = [C(NSMutableArray) new];
  id p = [proxy plugInKitPlugins]; for (unsigned long i = 0, n = [p count]; i < n; ++i) { id x = N(p, i), q = canon([[x dataContainerURL] path]); if ([x pluginIdentifier]) [a->kin addObject:[x pluginIdentifier]]; if (q && ![q isEqualToString:a->data ? a->data : @""] && owned(q, [x pluginIdentifier])) [a->plugs addObject:q]; }
  id g = [proxy groupContainerURLs], k = [g allKeys], all = apps(); for (unsigned long i = 0, n = [k count]; i < n; ++i) { id gid = N(k, i), q = canon([[g objectForKey:gid] path]); if (!q || !owned(q, gid)) continue; if ([gid isEqualToString:KEPTGROUP]) { a->kept = 1; continue; }
    BOOL other = 0; for (unsigned long j = 0, m = [all count]; j < m; ++j) { id o = N(all, j); if ([[o bundleIdentifier] isEqualToString:a->ident] || ![[o groupContainerURLs] objectForKey:gid]) continue; other = 1; mate(a, o); id on = [o localizedName]; if (on && ![a->sharedWith containsObject:on]) [a->sharedWith addObject:on]; }
    if (other) [a->shared addObject:q]; else { [a->groups addObject:q]; [a->gids addObject:gid]; } }
  static const char *m[][2] = { { "Caches/", "" }, { "Logs/", "" }, { "Preferences/", ".plist" }, { "Saved Application State/", ".savedState" }, { "SplashBoard/Snapshots/", "" }, { "HTTPStorages/", "" }, { "WebKit/", "" }, { "Cookies/", ".binarycookies" }, { "Application Support/", "" } };
  for (int i = 0; i < 9; ++i) { id q = cat(cat(cat(@"/private/var/mobile/Library/", str(m[i][0])), a->ident), str(m[i][1])); if (there(q)) [a->misc addObject:q]; } return a; }
static void remake(id data) { static const char *d[] = { "Documents", "Library", "Library/Caches", "Library/Preferences", "SystemData", "tmp" }; for (int i = 0; i < 6; ++i) mkdir([[data stringByAppendingPathComponent:str(d[i])] UTF8String], 0755); }
static BOOL ofApp(struct app *a, id key) { const char *k = key ? [key UTF8String] : 0; if (!k || k[0] == '/' || k[1] != ':') return 0; for (int i = -1; i < (int)([a->kin count] + [a->gids count]); ++i) { int n = i - (int)[a->kin count]; id o = i < 0 ? a->ident : n < 0 ? N(a->kin, i) : N(a->gids, n); char b[600]; snprintf(b, sizeof b, "%c:%.500s/", i < 0 ? 'D' : n < 0 ? 'X' : 'G', [o UTF8String]); if (cl_starts(k, b)) return 1; } return 0; }
static id pickedFrom(struct app *a, struct cl c) { id r = [C(NSMutableArray) array]; for (unsigned long i = 0; i < [c.items count]; ++i) if (ofApp(a, N(c.items, i))) [r addObject:N(c.items, i)]; return r; }
static id picked(struct app *a) { return pickedFrom(a, cl_load()); }
static void moveOld(struct app *a) { id u = [C(NSUserDefaults) standardUserDefaults], k = cat(@"iDroidStorage.extra.", a->ident), l = [u arrayForKey:k]; if (!l) return;
  struct cl c = cl_load(); int changed = 0;
  for (unsigned long i = 0; i < [l count]; ++i) { id o = N(l, i); if (![o isKindOfClass:objc_getClass("NSString")]) continue; id nk = [o hasPrefix:@"D/"] ? cat(cat(cat(@"D:", a->ident), @"/"), [o substringFromIndex:2]) : o; char p[1400]; if (cl_path(nk, p) && cl_allowed(p) && !cl_has(c, nk)) { [c.items addObject:nk]; changed = 1; } }
  if (!changed || cl_save(c)) [u removeObjectForKey:k]; } // from before the list was shared

// Looks
static id label(id text, id style, id color, long lines) { id l = [[C(UILabel) new] autorelease]; [l setText:text]; [l setFont:[C(UIFont) preferredFontForTextStyle:style]]; [l setTextColor:color]; [l setNumberOfLines:lines]; return l; }
static id stack(long axis, double space) { id v = [[C(UIStackView) new] autorelease]; [v setAxis:axis]; [v setSpacing:space]; return v; }
static void pin(id v, id to, double t, double l, double b, double r) { [v setTranslatesAutoresizingMaskIntoConstraints:0]; [[[v topAnchor] constraintEqualToAnchor:[to topAnchor] constant:t] setActive:1]; [[[v leadingAnchor] constraintEqualToAnchor:[to leadingAnchor] constant:l] setActive:1]; [[[v bottomAnchor] constraintEqualToAnchor:[to bottomAnchor] constant:-b] setActive:1]; [[[v trailingAnchor] constraintEqualToAnchor:[to trailingAnchor] constant:-r] setActive:1]; }
static id card(void) { id v = stack(1, 0); [v setBackgroundColor:[C(UIColor) secondarySystemGroupedBackgroundColor]]; id y = [v layer]; [y setCornerRadius:26]; [y setCornerCurve:@"continuous"]; [v setClipsToBounds:1]; return v; }
static id header(id t) { id s = stack(1, 0); [s setLayoutMargins:(In){ 14, 16, 0, 16 }]; [s setLayoutMarginsRelativeArrangement:1]; [s addArrangedSubview:label(t, @"UICTFontTextStyleHeadline", [C(UIColor) secondaryLabelColor], 0)]; return s; }
static id footer(id t) { id s = stack(1, 0); [s setLayoutMargins:(In){ 0, 16, 6, 16 }]; [s setLayoutMarginsRelativeArrangement:1]; [s addArrangedSubview:label(t, @"UICTFontTextStyleFootnote", [C(UIColor) secondaryLabelColor], 0)]; return s; }
struct row { id path, size, mark; void *more; };
static id row(id card, id title, id sub, id value, id mark, id color, Fn f, void *ctx, Fn hold, struct row *out) { id b = [C(UIButton) buttonWithType:0], h = stack(0, 10), v = stack(1, 2); [h setAlignment:3]; [h setUserInteractionEnabled:0]; if (!color) color = [C(UIColor) labelColor];
  if ([[card subviews] count]) { id line = [[C(UIView) new] autorelease], w = stack(1, 0); [line setBackgroundColor:[C(UIColor) separatorColor]]; [[[line heightAnchor] constraintEqualToConstant:0.5] setActive:1]; [w setLayoutMargins:(In){ 0, 16, 0, 16 }]; [w setLayoutMarginsRelativeArrangement:1]; [w addArrangedSubview:line]; [card addArrangedSubview:w]; }
  [v addArrangedSubview:label(title, @"UICTFontTextStyleBody", color, 2)]; if (sub) { id q = label(sub, @"UICTFontTextStyleCaption1", [C(UIColor) secondaryLabelColor], 2); [q setLineBreakMode:5]; [v addArrangedSubview:q]; } [h addArrangedSubview:v];
  id s = 0; if (value) { s = label(value, @"UICTFontTextStyleBody", [C(UIColor) secondaryLabelColor], 1); [s setContentHuggingPriority:900 forAxis:0]; [s setContentCompressionResistancePriority:900 forAxis:0]; [h addArrangedSubview:s]; }
  id m = 0; if (mark) { m = [[[C(UIImageView) alloc] initWithImage:[C(UIImage) systemImageNamed:mark]] autorelease]; [m setTintColor:[mark isEqualToString:@"checkmark"] ? [C(UIColor) systemBlueColor] : [C(UIColor) tertiaryLabelColor]]; [m setContentMode:1]; [[[m widthAnchor] constraintEqualToConstant:14] setActive:1]; [h addArrangedSubview:m]; }
  [b addSubview:h]; pin(h, b, 12, 16, 12, 16); if (f) [b addTarget:tap(f, ctx) action:@selector(run:) forControlEvents:1 << 6]; else [b setUserInteractionEnabled:0]; if (hold) [b addGestureRecognizer:[[[C(UILongPressGestureRecognizer) alloc] initWithTarget:tap(hold, ctx) action:@selector(run:)] autorelease]];
  [card addArrangedSubview:b]; if (out) { out->size = [s retain]; out->mark = [m retain]; } return b; }

// The page in front
struct page { id vc, cv, tv, box; struct app *a; int rows; struct row r[64]; long total; double base; Sz2 seen; double wide, high; int stale; }; static struct page *cur;
static void nothing(void *c, id x) {}
static id top(id vc) { id p; while ((p = [vc presentedViewController])) vc = p; return vc; }
static id host(void) { id n = [cur->vc navigationController]; return top(n ? n : cur->vc); }
static void say(id title, id msg) { if (!cur) return; id a = [C(UIAlertController) alertControllerWithTitle:title message:msg preferredStyle:1]; [a addAction:[C(UIAlertAction) actionWithTitle:L("OK", "好") style:1 handler:0]]; [host() presentViewController:a animated:1 completion:0]; }
static void ask(id title, id msg, id yes, Fn f, void *c, id also, Fn g) { id a = [C(UIAlertController) alertControllerWithTitle:title message:msg preferredStyle:1]; [a addAction:[C(UIAlertAction) actionWithTitle:L("Cancel", "取消") style:1 handler:0]]; [a addAction:[C(UIAlertAction) actionWithTitle:yes style:2 handler:blk(f, c)]]; if (also) [a addAction:[C(UIAlertAction) actionWithTitle:also style:2 handler:blk(g, c)]]; [host() presentViewController:a animated:1 completion:0]; }
static void openIt(void *c, id x) { id p = ((struct row *)c)->path, u = [C(NSURL) fileURLWithPath:p isDirectory:1]; id s = [[u absoluteString] stringByReplacingOccurrencesOfString:@"file://" withString:@"shareddocuments://"]; [[C(UIApplication) sharedApplication] openURL:[C(NSURL) URLWithString:s] options:[C(NSDictionary) dictionary] completionHandler:0]; }
static void copyIt(void *c, id g) { if ([g state] != 1) return; [[C(UIPasteboard) generalPasteboard] setString:((struct row *)c)->path]; say(L("Path copied", "路径已复制"), ((struct row *)c)->path); }
static void place(void); static void measure(struct page *p);
static struct row *folder(struct page *p, id card, id title, id path) { if (p->rows == 64) return 0; struct row *r = &p->r[p->rows++]; r->path = path; struct st64 st; BOOL dir = !lstat([path UTF8String], &st) && DIR_(st.mode); if (!dir) r->path = [[path stringByDeletingLastPathComponent] retain]; else [path retain]; row(card, title, path, @"", @"chevron.right", 0, openIt, r, copyIt, r); r->more = [path retain]; return r; }
struct done { struct page *p; struct row *r; long n; };
static void show(void *x) { struct done *d = x; if (d->p == cur) { [d->r->size setText:bytes(d->n)]; cur->stale = 1; [cur->cv setNeedsLayout]; } free(d); }
static void measured(void *x) { struct page *p = x; for (int i = 0; p == cur && i < p->rows; ++i) { if (!p->r[i].more) continue; id pool = [C(NSAutoreleasePool) new]; long n = size(p->r[i].more); [pool release]; struct done *d = malloc(sizeof *d); d->p = p; d->r = &p->r[i]; d->n = n; dispatch_async_f(dispatch_get_main_queue(), d, show); } }
static void measure(struct page *p) { dispatch_async_f(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), p, measured); }

// Clearing. The work is done away from the main thread, after the app has been stopped.
struct sums; static struct sums *shownSums; static void sumUp(struct sums *s);
struct job { struct app *a; int what, cache, tmp, logs; id extra; id err; }; static struct job pendingPlan; static int busyNow;
static int sumsAlive(struct app *a);
static void finished(void *x) { struct job *j = x; busyNow = 0; if (j->err) say(L("Nothing was cleared", "没有清除"), j->err); else { id m = cat(bytes(freed), L(" freed.", " 已释放。")); if (failed) m = cat(m, L(" Some items could not be deleted.", " 部分项目无法删除。")); say(L("Done", "完成"), m); if (cur) measure(cur); if (sumsAlive(j->a)) sumUp(shownSums); } [j->extra release]; [j->err release]; free(j); }

// An app can put links into its own folders, so its data is deleted step by step from /private/var without following any.
static void clean(id path, enum sc_mode mode) { const char *c = [path UTF8String]; sc_result r = { .pick = cl_spare }; sc_node base; if (!c || strncmp(c, "/private/var/", 13) || strlen(c) < 30 || !sc_base(&base, "/private/var")) { ++failed; return; }
  sc_clean(&base, c + 13, mode, 1, &r); close(base.fd); failed += r.failed; freed += r.freed; }
static BOOL kindOf(id p, int dir) { struct st64 st; return !lstat([p UTF8String], &st) && (dir ? DIR_(st.mode) : REG_(st.mode) && st.nlink == 1); }
static void forget(id dir) { id p = [dir stringByAppendingPathComponent:@"Library/Preferences"]; if (!kindOf(dir, 1) || !kindOf([p stringByDeletingLastPathComponent], 1) || !kindOf(p, 1)) return; id l = [[C(NSFileManager) defaultManager] contentsOfDirectoryAtPath:p error:0];
  for (unsigned long i = 0; i < [l count]; ++i) { id n = N(l, i); if (![n hasSuffix:@".plist"] || [n hasPrefix:@"."] || !kindOf([p stringByAppendingPathComponent:n], 0)) continue; n = [n stringByDeletingPathExtension]; forgetPrefs(n, dir); forgetPrefs(n, [dir substringFromIndex:8]); } } // the service may know the folder as /var/ too
static void reset(id list) { for (unsigned long i = 0; i < [list count]; ++i) { id q = N(list, i); forget(q); clean(q, SC_DATA); } }
static void clearing(void *x) { struct job *j = x; struct app *a = j->a; id pool = [C(NSAutoreleasePool) new]; failed = 0; freed = 0;
  int held = stopApp(a->ident, a->kin); if (j->what == 2) for (unsigned long i = 0; !held && i < [a->mates count]; ++i) held = stopApp(N(N(a->mates, i), 0), N(N(a->mates, i), 1)); // they have the shared files open
  if (held) j->err = [L("The app, or one it shares data with, could not be closed.", "无法结束这个应用，或与它共用数据的应用。") retain];
  else if (j->what == 0) {
    int flags = (j->cache ? CL_F_CACHE : 0) | (j->tmp ? CL_F_TMP : 0) | (j->logs ? CL_F_LOG : 0);
    sc_result r = { 0 };
    if (flags) {
      if (a->data) cl_scan_container([a->data UTF8String], flags, cl_spare, &r);
      for (unsigned long i = 0; i < [a->plugs count]; ++i) cl_scan_container([N(a->plugs, i) UTF8String], flags, cl_spare, &r);
      for (unsigned long i = 0; i < [a->groups count]; ++i) cl_scan_container([N(a->groups, i) UTF8String], flags, cl_spare, &r);
      if (sc_id([a->ident UTF8String])) {
        if (j->cache) cl_empty([cat(@"/private/var/mobile/Library/Caches/", a->ident) UTF8String], cl_spare, &r);
        if (j->logs) cl_empty([cat(@"/private/var/mobile/Library/Logs/", a->ident) UTF8String], cl_spare, &r);
      }
    }
    for (unsigned long i = 0; i < [j->extra count]; ++i) cl_item(N(j->extra, i), &r);
    failed += r.failed; freed += r.freed;
  }
  else { if (a->data) { forget(a->data); clean(a->data, SC_DATA); remake(a->data); } reset(a->plugs); for (unsigned long i = 0; i < [a->plugs count]; ++i) remake(N(a->plugs, i)); reset(a->groups); if (j->what == 2) reset(a->shared);
    if (kindOf(cat(cat(@"/private/var/mobile/Library/Preferences/", a->ident), @".plist"), 0)) forgetPrefs(a->ident, 0);
    for (unsigned long i = 0; i < [a->misc count]; ++i) clean(N(a->misc, i), SC_DELETE); }
  [pool release]; dispatch_async_f(dispatch_get_main_queue(), j, finished); }
static void begin(struct app *a, int what, int cache, int tmp, int logs, id extra) { if (busyNow) return; busyNow = 1; struct job *j = calloc(1, sizeof *j); j->a = a; j->what = what; j->cache = cache; j->tmp = tmp; j->logs = logs; j->extra = [extra retain]; dispatch_async_f(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), j, clearing); }
static id quoted(id n) { return cat(cat(zh ? str("“") : str("\""), n), zh ? str("”") : str("\"")); }
static void doData(void *c, id x) { begin(c, 1, 0, 0, 0, 0); }
static void doShared(void *c, id x) { begin(c, 2, 0, 0, 0, 0); }
static void doCache(void *c, id x) { struct job p = pendingPlan; pendingPlan.extra = 0; begin(p.a ? p.a : (struct app *)c, 0, p.cache, p.tmp, p.logs, p.extra); [p.extra release]; }
static void askData(void *c, id x) { struct app *a = c; id m = L("The app is closed, and its documents, settings, caches and app groups are deleted for good. Passwords in the keychain stay.", "应用会被关闭，它的文稿、设置、缓存和应用组会被永久删除。钥匙串里的密码会保留。");
  if ([a->shared count]) m = cat(m, cat(L("\n\nSome app groups are also used by these apps, which are closed too if you clear the groups: ", "\n\n有些应用组还被这些应用使用，一起清除时它们也会被关闭："), [a->sharedWith componentsJoinedByString:zh ? str("、") : @", "])); if (a->kept) m = cat(m, L("\n\nThe files under On My iPhone stay.", "\n\n“我的 iPhone”里的文件会保留。"));
  ask(cat(cat(L("Clear all data of ", "清除"), quoted(a->name)), L("?", "的全部数据？")), m, L("Clear Data", "清除数据"), doData, a, [a->shared count] ? L("Clear Data and Shared Groups", "连同共用的应用组一起清除") : 0, doShared); }
static void askCache(void *c, id x) { struct app *a = c; struct cl k = cl_load(); id e = pickedFrom(a, k);
  if (!k.cache && !k.tmp && !k.logs && ![e count]) { say(L("Nothing to Clear", "没有要清理的内容"), L("Caches, temporary files and logs are turned off in the clean-up list, and no extra folders are selected for this app.", "清理配置里关掉了缓存、临时文件和日志，且没有为这个应用自选目录。")); return; }
  id m = L("The app is closed, and the following are deleted permanently:\n", "应用会被关闭，并直接删除以下内容：\n");
  if (k.cache) m = cat(m, L("\n• Caches (cache / Caches)", "\n• 缓存目录（cache / Caches）"));
  if (k.tmp) m = cat(m, L("\n• Temporary files (tmp)", "\n• 临时目录（tmp）"));
  if (k.logs) m = cat(m, L("\n• Logs (log / logs)", "\n• 日志目录（log / logs）"));
  if (k.cache || k.tmp || k.logs) m = cat(m, L("\n\nDatabases and files changed in the last hour stay in folders of these names that the app made elsewhere.", "\n\n应用在别处自建的同名目录里，数据库和一小时内改动过的文件会保留。"));
  if ([e count]) { m = cat(m, L("\n\nAlso, as you chose:", "\n\n还包括你选的：")); for (unsigned long i = 0; i < [e count]; ++i) m = cat(cat(m, @"\n• "), N(e, i)); }
  [pendingPlan.extra release]; pendingPlan = (struct job){ a, 0, k.cache, k.tmp, k.logs, [e copy], 0 };
  ask(cat(cat(L("Clear the cache of ", "清除"), quoted(a->name)), L("?", "的缓存？")), m, L("Clear Cache", "清除缓存"), doCache, a, 0, 0); }
static void remove_(void *c, id x) { if (cur && cur->tv) [cur->vc deleteApp]; } // Apple's own: it asks, and it knows what may go

// A sheet of its own, for the choice of folders and for Apple Intelligence
static void closeSheet(void *c, id x) { id n = cur ? [cur->vc navigationController] : 0; if (cur) [(n ? n : cur->vc) dismissViewControllerAnimated:1 completion:0]; }
static id sheet(id title) { id vc = [[C(UIViewController) new] autorelease], v = [vc view], sc = [[C(UIScrollView) new] autorelease], b = stack(1, 10); [v setBackgroundColor:[C(UIColor) systemGroupedBackgroundColor]]; [v addSubview:sc]; pin(sc, v, 0, 0, 0, 0); [sc addSubview:b]; pin(b, [sc contentLayoutGuide], 12, 16, 40, 16); [[[b widthAnchor] constraintEqualToAnchor:[[sc frameLayoutGuide] widthAnchor] constant:-32] setActive:1];
  [vc setTitle:title]; [[vc navigationItem] setRightBarButtonItem:[[[C(UIBarButtonItem) alloc] initWithBarButtonSystemItem:0 target:tap(closeSheet, 0) action:@selector(run:)] autorelease]]; id nav = [[[C(UINavigationController) alloc] initWithRootViewController:vc] autorelease]; [host() presentViewController:nav animated:1 completion:0]; return b; }
struct choice { struct app *a; id key; struct row r; };
static void toggle(void *c, id x) { struct choice *h = c; BOOL had = cl_has(cl_load(), h->key); cl_set(h->key, !had); [h->r.mark setHidden:had]; }
struct sized { id path, label; long n; };
static void sizeShown(void *x) { struct sized *z = x; [z->label setText:bytes(z->n)]; [z->label release]; [z->path release]; free(z); }
static void sizeWork(void *x) { struct sized *z = x; id pool = [C(NSAutoreleasePool) new]; z->n = size(z->path); [pool release]; dispatch_async_f(dispatch_get_main_queue(), z, sizeShown); }
static void later(id path, id lab) { struct sized *z = calloc(1, sizeof *z); z->path = [path retain]; z->label = [lab retain]; dispatch_async_f(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), z, sizeWork); }
static int choices(struct app *a, id card, id root, id pre, const char *sub) { id dir = sub[0] ? [root stringByAppendingPathComponent:str(sub)] : root, l = [[[C(NSFileManager) defaultManager] contentsOfDirectoryAtPath:dir error:0] sortedArrayUsingSelector:@selector(localizedStandardCompare:)], sel = picked(a); int n = 0;
  for (unsigned long i = 0; i < [l count] && i < 200; ++i) { id f = N(l, i); const char *q = [f UTF8String]; if (strstr(q, ".com.apple.mobile_container_manager")) continue; if (!sub[0] && (!strcmp(q, "Library") || !strcmp(q, "tmp") || !strcmp(q, "Documents") || !strcmp(q, "SystemData"))) continue; if (!strcmp(sub, "Library") && !strcmp(q, "Caches")) continue;
    id rel = sub[0] ? cat(cat(str(sub), @"/"), f) : f; struct choice *h = calloc(1, sizeof *h); h->a = a; h->key = [cat(pre, rel) retain]; char at[1400]; if (!cl_real([[root stringByAppendingPathComponent:rel] UTF8String], at) || !cl_allowed(at)) { [h->key release]; free(h); continue; } row(card, f, rel, @"", @"checkmark", 0, toggle, h, 0, &h->r); [h->r.mark setHidden:![sel containsObject:h->key]]; later([root stringByAppendingPathComponent:rel], h->r.size); ++n; } return n; }
static void choose(void *c, id g) { if ([g state] != 1) return; struct app *a = c; id b = sheet(L("Clear Cache Also Clears", "清除缓存时一并清除")); [b addArrangedSubview:footer(L("Caches, temporary files and logs go as set in Clean Up in Files. Tick what else is to be cleared each time. The list is the same one. These folders can hold things you want to keep.", "缓存、临时文件和日志按“文件”里清理页的设置处理。勾选每次还要清除的目录。两边共用这一份配置。这些目录里可能有你想保留的内容。"))];
  static const char *s[] = { "Documents", "Library", "" }; if (a->data) for (int i = 0; i < 3; ++i) { id k = card(); if (choices(a, k, a->data, cat(cat(@"D:", a->ident), @"/"), s[i])) { [b addArrangedSubview:header(s[i][0] ? str(s[i]) : L("Other", "其他"))]; [b addArrangedSubview:k]; } }
  for (unsigned long i = 0; i < [a->groups count]; ++i) { id pre = cat(cat(@"G:", N(a->gids, i)), @"/"), k = card(); int n = choices(a, k, N(a->groups, i), pre, "Library") + choices(a, k, N(a->groups, i), pre, "Documents") + choices(a, k, N(a->groups, i), pre, ""); if (n) { [b addArrangedSubview:header(cat(L("App group ", "应用组 "), N(a->gids, i)))]; [b addArrangedSubview:k]; } } }

// Apple Intelligence: the models it downloads
#define ASSETS @"/private/var/MobileAsset/AssetsV2"
static id models(void) { id l = [[C(NSFileManager) defaultManager] contentsOfDirectoryAtPath:ASSETS error:0], r = [C(NSMutableArray) array]; for (unsigned long i = 0; i < [l count]; ++i) if (strstr([N(l, i) UTF8String], "MobileAsset_UAF_FM_")) [r addObject:[ASSETS stringByAppendingPathComponent:N(l, i)]]; return r; }
static void removed(void *x) { busyNow = 0; closeSheet(0, 0); id m = cat(bytes(freed), L(" freed. Turn off Apple Intelligence in Settings too, or iOS will download the models again.", " 已释放。请同时在“设置”里关闭 Apple 智能，否则 iOS 会重新下载模型。")); if (failed) m = cat(m, L(" Some items could not be deleted.", " 部分项目无法删除。")); if (cur) { cur->stale = 1; measure(cur); } say(L("Done", "完成"), m); }
static void removing(void *x) { id pool = [C(NSAutoreleasePool) new]; failed = 0; freed = 0; id l = models(); for (unsigned long i = 0; i < [l count]; ++i) clean(N(l, i), SC_DELETE); [pool release]; dispatch_after_f(dispatch_time(0, 500000000), dispatch_get_main_queue(), 0, removed); }
static void doModels(void *c, id x) { if (busyNow) return; busyNow = 1; dispatch_async_f(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), 0, removing); }
static void askModels(void *c, id x) { ask(L("Remove Apple Intelligence?", "卸载 Apple 智能？"), L("All its downloaded models are deleted. Writing Tools, Image Playground and the like stop working until they are downloaded again.", "它下载的全部模型会被删除。写作工具、图乐园等功能在重新下载之前不能使用。"), L("Remove", "卸载"), doModels, 0, 0, 0); }
static void openAssets(void *c, id x) { openIt(c, x); }
static void intelligence(void *c, id x) { id b = sheet(L("Apple Intelligence", "Apple 智能")), k = card(), l = models(); [b addArrangedSubview:k];
  for (unsigned long i = 0; i < [l count]; ++i) { struct row *r = calloc(1, sizeof *r); r->path = [N(l, i) retain]; id n = [N(l, i) lastPathComponent]; row(k, [n substringFromIndex:sizeof "com_apple_MobileAsset_UAF_FM_" - 1], r->path, @"", @"chevron.right", 0, openIt, r, copyIt, r); later(r->path, r->size); }
  if (![l count]) { struct row *r = calloc(1, sizeof *r); r->path = [ASSETS retain]; row(k, L("No Models Downloaded", "没有下载模型"), r->path, 0, @"chevron.right", 0, openIt, r, copyIt, r); [b addArrangedSubview:footer(L("Models are stored here, in folders with UAF_FM in their names, once Apple Intelligence downloads them.", "Apple 智能下载模型后，会存放在这个目录里名字带 UAF_FM 的文件夹中。"))]; return; }
  id q = card(); row(q, L("Remove Apple Intelligence", "卸载 Apple 智能"), 0, 0, 0, [C(UIColor) systemRedColor], askModels, 0, 0, 0); [b addArrangedSubview:q]; }

// System Data
static const char *sys[][3] = { { "Logs", "日志", "/private/var/db/diagnostics" }, { "Crash Reports", "崩溃报告", "/private/var/mobile/Library/Logs/CrashReporter" }, { "System Logs", "系统记录", "/private/var/log" }, { "Caches", "系统缓存", "/private/var/mobile/Library/Caches" }, { "Temporary Files", "临时文件", "/private/var/tmp" }, { "Temporary Files (mobile)", "临时文件（mobile）", "/private/var/mobile/tmp" },
  { "Downloaded Assets", "下载的资源", "/private/var/MobileAsset" }, { "System Databases", "系统数据库", "/private/var/db" }, { "Library", "资源库", "/private/var/mobile/Library" }, { "System Containers", "系统容器", "/private/var/containers/Data" }, { "Service Data", "服务数据", "/private/var/mobile/Containers/Data/InternalDaemon" }, { "Extension Data", "扩展数据", "/private/var/mobile/Containers/Data/PluginKitPlugin" }, { "Virtual Memory", "虚拟内存", "/private/var/vm" }, { "Root's Home", "root 目录", "/private/var/root" }, { "Jailbreak", "越狱", "/private/var/jb/" } };
static void cleaning(void *x) { struct job *j = x; id pool = [C(NSAutoreleasePool) new]; failed = 0; freed = 0;
  sc_result r = { 0 };
  cl_clean_system(j->cache, j->tmp, j->logs, &r);
  r.failed = 0;
  for (unsigned long i = 0; i < [j->extra count]; ++i) cl_item(N(j->extra, i), &r);
  failed = r.failed; freed = r.freed;
  [pool release]; dispatch_async_f(dispatch_get_main_queue(), j, finished); }
static void doClean(void *c, id x) { if (busyNow) return; busyNow = 1; struct job *j = calloc(1, sizeof *j); *j = pendingPlan; pendingPlan.extra = 0; dispatch_async_f(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), j, cleaning); }
static void askClean(void *c, id x) { struct cl k = cl_load(); id abs = [C(NSMutableArray) array], more = @"";
  for (unsigned long i = 0; i < [k.items count]; ++i) { id o = N(k.items, i); const char *q = [o UTF8String]; if (q && (*q == '/' || (*q && q[1] == ':' && strchr("ITYG", *q)))) { [abs addObject:o]; more = cat(cat(more, @"\n• "), *q == '/' ? o : str(q + 2)); } }
  if (!k.cache && !k.tmp && !k.logs && ![abs count]) { say(L("Nothing to Clear", "没有要清理的内容"), L("Caches, temporary files and logs are turned off in the clean-up list, and no system paths are listed.", "清理配置里关掉了缓存、临时文件和日志，且没有添加系统路径。")); return; }
  id m = L("The following system items are deleted permanently. Databases, downloaded assets and files changed in the last hour stay.\n", "将直接删除以下系统内容。数据库、下载的资源和一小时内改动过的文件会保留。\n");
  if (k.cache) m = cat(m, L("\n• System caches (cache / Caches)", "\n• 系统缓存目录（cache / Caches）"));
  if (k.tmp) m = cat(m, L("\n• Temporary files (tmp)", "\n• 系统临时目录（tmp）"));
  if (k.logs) m = cat(m, L("\n• Logs & crash reports (log / logs)", "\n• 系统日志与崩溃报告（log / logs）"));
  if ([more length]) m = cat(m, cat(L("\n\nAlso, from your clean-up list:", "\n\n还包括清理路径里的："), more));
  [pendingPlan.extra release]; pendingPlan = (struct job){ 0, 0, k.cache, k.tmp, k.logs, [abs copy], 0 };
  ask(L("Clean System Data?", "清理系统数据？"), m, L("Clean", "清理"), doClean, 0, 0, 0); }

// The block that goes under Apple's list
static id stOf(id specs) { for (unsigned long i = 0; i < [specs count]; ++i) { id a = [[N(specs, i) properties] objectForKey:@"stStorageApp"]; if (a) return a; } return 0; }
static id button(id text, id image, id color, Fn f, void *c, Fn hold, BOOL on) { id g = [C(UIButtonConfiguration) plainButtonConfiguration]; [g setTitle:text]; [g setImage:[C(UIImage) systemImageNamed:image]]; [g setImagePlacement:1]; [g setImagePadding:7]; [g setButtonSize:1]; [g setContentInsets:(In){ 0, 2, 0, 2 }]; [g setTitleLineBreakMode:4]; [g setBaseForegroundColor:color]; id b = [C(UIButton) buttonWithConfiguration:g primaryAction:0]; [b setEnabled:on]; [b addTarget:tap(f, c) action:@selector(run:) forControlEvents:1 << 6]; if (hold) [b addGestureRecognizer:[[[C(UILongPressGestureRecognizer) alloc] initWithTarget:tap(hold, c) action:@selector(run:)] autorelease]]; return b; }
// A heading that folds the card below it, and its note; it stays that way
struct fold { id card, note, mark; }; static void fit(struct page *p); static void place(void);
static void folded(struct fold *f, BOOL shut) { [f->card setHidden:shut]; [f->note setHidden:shut]; [f->mark setImage:[C(UIImage) systemImageNamed:shut ? @"chevron.down" : @"chevron.up"]]; }
#define FOLDED @"iDroidStorage.folded"
static void flip(void *c, id x) { id u = [C(NSUserDefaults) standardUserDefaults]; BOOL s = ![u boolForKey:FOLDED]; [u setBool:s forKey:FOLDED]; folded(c, s); if (!cur) return; if (cur->tv) fit(cur); else { cur->stale = 1; [cur->cv setNeedsLayout]; place(); } }
static void folding(id box, id title, id card, id note) { struct fold *f = calloc(1, sizeof *f); f->card = [card retain]; f->note = [note retain]; id b = [C(UIButton) buttonWithType:0], h = stack(0, 10); [h setAlignment:3]; [h setUserInteractionEnabled:0]; [h addArrangedSubview:label(title, @"UICTFontTextStyleHeadline", [C(UIColor) secondaryLabelColor], 1)];
  f->mark = [[C(UIImageView) alloc] initWithImage:[C(UIImage) systemImageNamed:@"chevron.up"]]; [f->mark setTintColor:[C(UIColor) secondaryLabelColor]]; [f->mark setContentMode:1]; [[[f->mark widthAnchor] constraintEqualToConstant:16] setActive:1]; [h addArrangedSubview:f->mark]; [b addSubview:h]; pin(h, b, 14, 16, 4, 16); [b setAccessibilityLabel:title]; [b addTarget:tap(flip, f) action:@selector(run:) forControlEvents:1 << 6];
  [box addArrangedSubview:b]; [box addArrangedSubview:card]; [box addArrangedSubview:note]; folded(f, [[C(NSUserDefaults) standardUserDefaults] boolForKey:FOLDED]); }

// An app's storage, on a page of its own
struct sums { struct app *a; long ios; id lab[4]; long n[4]; }; static struct sums *shownSums;
static int sumsAlive(struct app *a) { return shownSums && shownSums->lab[0] && [shownSums->lab[0] window] && (!a || shownSums->a == a); }
static void summed(void *x) { struct sums *s = x; if (s == shownSums) for (int i = 0; i < 4; ++i) [s->lab[i] setText:bytes(s->n[i])]; }
static void summing(void *x) { struct sums *s = x; struct app *a = s->a; id pool = [C(NSAutoreleasePool) new]; struct cl cfg = cl_load(); int flags = cl_flags(cfg);
  long all = 0, c = 0; id l[] = { a->plugs, a->groups, a->misc };
  if (a->data) { all += size(a->data); c += cl_container_cache_size([a->data UTF8String], flags); }
  for (int k = 0; k < 3; ++k) for (unsigned long i = 0; i < [l[k] count]; ++i) {
    id q = N(l[k], i); long z = size(q); all += z;
    if (k == 2) { if ((cfg.cache && [q hasPrefix:@"/private/var/mobile/Library/Caches/"]) || (cfg.logs && [q hasPrefix:@"/private/var/mobile/Library/Logs/"])) c += z; continue; }
    c += cl_container_cache_size([q UTF8String], flags);
  }
  s->n[0] = s->ios > 0 ? s->ios : a->bundle ? size(a->bundle) : 0; s->n[1] = all > c ? all - c : 0; s->n[2] = c; s->n[3] = s->n[0] + s->n[1] + c; [pool release]; dispatch_async_f(dispatch_get_main_queue(), s, summed); }
static void sumUp(struct sums *s) { dispatch_async_f(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), s, summing); }
static void storagePage(void *c, id x) { struct app *a = c; id nav = cur ? [cur->vc navigationController] : 0; if (!nav) return; id vc = [[C(UIViewController) new] autorelease], v = [vc view], sc = [[C(UIScrollView) new] autorelease], b = stack(1, 10); [v setBackgroundColor:[C(UIColor) systemGroupedBackgroundColor]]; [v addSubview:sc]; pin(sc, v, 0, 0, 0, 0); [sc addSubview:b]; pin(b, [sc contentLayoutGuide], 12, 16, 40, 16); [[[b widthAnchor] constraintEqualToAnchor:[[sc frameLayoutGuide] widthAnchor] constant:-32] setActive:1]; [vc setTitle:L("Storage", "存储")];
  id head = stack(1, 10), im = [C(UIImage) _applicationIconImageForBundleIdentifier:a->ident format:2 scale:3.0]; [head setAlignment:3]; [head setLayoutMargins:(In){ 8, 0, 10, 0 }]; [head setLayoutMarginsRelativeArrangement:1]; if (im) { id i = [[[C(UIImageView) alloc] initWithImage:im] autorelease]; [i setContentMode:1]; [[[i widthAnchor] constraintEqualToConstant:64] setActive:1]; [[[i heightAnchor] constraintEqualToConstant:64] setActive:1]; [head addArrangedSubview:i]; } [head addArrangedSubview:label(a->name, @"UICTFontTextStyleTitle2", [C(UIColor) labelColor], 2)]; [b addArrangedSubview:head];
  BOOL any = a->data || [a->groups count] || [a->plugs count] || [a->misc count]; id bar = card(), blue = [C(UIColor) systemBlueColor]; [bar setAxis:0]; [bar setDistribution:1]; [bar addArrangedSubview:button(L("Clear Data", "清理数据"), @"externaldrive.badge.xmark", any ? [C(UIColor) systemRedColor] : [C(UIColor) tertiaryLabelColor], askData, a, 0, any)]; [bar addArrangedSubview:button(L("Clear Cache", "清理缓存"), @"clock.arrow.circlepath", any ? blue : [C(UIColor) tertiaryLabelColor], askCache, a, choose, any)]; [[[bar heightAnchor] constraintEqualToConstant:84] setActive:1];
  [b addArrangedSubview:bar]; [b addArrangedSubview:footer(L("Touch and hold Clear Cache to choose more folders for it.", "按住“清理缓存”可以自选还要清理的目录。"))];
  struct sums *s = calloc(1, sizeof *s); s->a = a; id so = stOf([cur->vc specifiers]); s->ios = so ? [so staticSize] : 0; id k = card(); const char *t[][2] = { { "App Size", "应用大小" }, { "User Data", "用户数据" }, { "Cache", "缓存" }, { "Total", "总计" } }; for (int i = 0; i < 4; ++i) { struct row r = { 0 }; row(k, str(t[i][zh]), 0, @"…", 0, 0, 0, 0, 0, &r); s->lab[i] = r.size; } [b addArrangedSubview:k]; shownSums = s; [nav pushViewController:vc animated:1]; sumUp(s); }
static void offload(void *c, id x) { if (cur && cur->tv) [cur->vc demoteApp]; } static void reload_(void *c, id x) { if (cur && cur->tv) [cur->vc reinstallApp]; } // Apple's own as well
static void appPage(struct page *p) { struct app *a = p->a; id b = p->box, bar = card(), k = card(); [bar setAxis:0]; [bar setDistribution:1]; BOOL can = [p->vc removeAllowed], any = a->data || [a->groups count] || [a->plugs count] || [a->misc count]; id blue = [C(UIColor) systemBlueColor];
  id no = [C(UIColor) tertiaryLabelColor], st = stOf([p->vc specifiers]); BOOL gone = st && [st isDemoted], may = gone || (st && [st isDemotable]); [bar addArrangedSubview:gone ? button(L("Reinstall", "重新安装"), @"icloud.and.arrow.down", blue, reload_, 0, 0, 1) : button(L("Offload", "卸载并保留数据"), @"square.and.arrow.up.on.square", may ? blue : no, offload, 0, 0, may)];
  [bar addArrangedSubview:button(L("Storage", "存储"), @"internaldrive", (any || a->bundle) ? blue : no, storagePage, a, 0, any || a->bundle)]; [bar addArrangedSubview:button(L("Uninstall", "卸载"), @"trash", can ? [C(UIColor) systemRedColor] : no, remove_, 0, 0, can)]; [[[bar heightAnchor] constraintEqualToConstant:84] setActive:1];
  [b addArrangedSubview:bar]; folding(b, L("Storage Locations", "存储位置"), k, footer(L("Tap to open in Files. Touch and hold to copy the path.", "点按在“文件”中打开，按住可拷贝路径。")));
  if (a->bundle) folder(p, k, L("App", "应用本体"), a->bundle); if (a->data) folder(p, k, L("Documents & Data", "文稿与数据"), a->data); for (unsigned long i = 0; i < [a->groups count]; ++i) folder(p, k, cat(L("App Group ", "应用组 "), N(a->gids, i)), N(a->groups, i)); for (unsigned long i = 0; i < [a->shared count]; ++i) folder(p, k, L("Shared App Group", "共用的应用组"), N(a->shared, i)); for (unsigned long i = 0; i < [a->plugs count]; ++i) folder(p, k, L("Extension Data", "扩展数据"), N(a->plugs, i)); for (unsigned long i = 0; i < [a->misc count]; ++i) folder(p, k, L("Other", "其他"), N(a->misc, i)); }
static void place(void) { struct page *p = cur; id cv = p->cv; if (!cv) return; Sz2 cs = [cv contentSize]; Rc bo = [cv bounds]; if (cs.h < 10) return;
  if (p->stale || cs.w != p->seen.w || cs.h != p->seen.h || bo.w != p->wide) { p->seen = cs; p->wide = bo.w; double y = cs.h;
    if (p->stale || !p->high) p->high = [p->box systemLayoutSizeFittingSize:(Sz2){ bo.w, 0 } withHorizontalFittingPriority:1000 verticalFittingPriority:50].h; p->stale = 0; [p->box setFrame:(Rc){ 0, y, bo.w, p->high }]; In i = [cv contentInset]; double b = p->base + y + p->high - cs.h + 24; if (i.b != b) { i.b = b; [cv setContentInset:i]; } }
  id s = [[cv subviews] lastObject]; if (s != p->box && [s isKindOfClass:objc_getClass("UICollectionViewCell")]) [cv bringSubviewToFront:p->box]; }
static void (*o_lay)(id, SEL); static void h_lay(id me, SEL c) { o_lay(me, c); if (cur && cur->cv == me) place(); }
static id list(id v, int d) { if ([v isKindOfClass:objc_getClass("UICollectionView")]) return v; id l = [v subviews]; for (unsigned long i = 0; d < 60 && i < [l count]; ++i) { id r = list(N(l, i), d + 1); if (r) return r; } return 0; }
static id word(const char *bundle, id key, id table) { id b = [C(NSBundle) bundleWithPath:str(bundle)]; return b ? [b localizedStringForKey:key value:@"" table:table] : @""; }
static id titleOf(id vc) { id t = [[vc navigationItem] title]; if (![t length]) t = [vc title]; return t ? t : @""; }
#ifdef DBG
// On folders of the test's own only
static void trial(void *x) { id t = @"/private/var/tmp/fxst/0000000000000000"; if (!there(t)) return; struct app *a = calloc(1, sizeof *a); a->ident = @"fx.test"; a->bundle = @"/private/var/tmp/fxst/App.app"; a->data = [[t stringByAppendingPathComponent:@"data"] retain]; a->plugs = [C(NSMutableArray) new]; a->groups = [C(NSMutableArray) new]; a->gids = [C(NSMutableArray) new]; a->shared = [C(NSMutableArray) new]; a->misc = [C(NSMutableArray) new]; a->kin = [C(NSMutableArray) new];
  [a->groups addObject:[t stringByAppendingPathComponent:@"group"]]; [a->gids addObject:@"group.fx"]; [a->shared addObject:[t stringByAppendingPathComponent:@"shared"]]; [a->misc addObject:[t stringByAppendingPathComponent:@"misc.plist"]]; struct job *j = calloc(1, sizeof *j); j->a = a; j->what = there([t stringByAppendingPathComponent:@"all"]) ? 1 : 0; j->cache = 1; j->tmp = 1; j->logs = 1; j->extra = [C(NSMutableArray) new]; [j->extra addObject:@"D:fx.test/Documents/pick"]; [j->extra addObject:@"G:group.fx/Library/one"];
  [a->plugs addObject:[t stringByAppendingPathComponent:@"plug"]]; { void (*sv)(id, id, id, id, id, id) = dlsym((void *)-2, "_CFPreferencesSetValueWithContainer"); signed char (*sy)(id, id, id, id) = dlsym((void *)-2, "_CFPreferencesSynchronizeWithContainer"); id u = @"kCFPreferencesCurrentUser", h = @"kCFPreferencesAnyHost"; sv(@"old", @"v", @"fx.test", u, h, a->data); sy(@"fx.test", u, h, a->data); usleep(2500000); lg("prefs before", [[C(NSDictionary) dictionaryWithContentsOfFile:[a->data stringByAppendingPathComponent:@"Library/Preferences/fx.test.plist"]] description], 0, 0, 0);
  clearing(j); lg("trial", j->err, 0, 0, freed * 100 + failed); usleep(2000000); sv(@"new", @"v", @"fx.test", u, h, a->data); sy(@"fx.test", u, h, a->data); usleep(2500000); lg("prefs after", [[C(NSDictionary) dictionaryWithContentsOfFile:[a->data stringByAppendingPathComponent:@"Library/Preferences/fx.test.plist"]] description], 0, 0, 0); } }
#endif
static struct page *fresh(id vc) { struct page *p = calloc(1, sizeof *p); p->vc = [vc retain]; shownSums = 0; if (cur) { if (cur->cv) [cur->box removeFromSuperview]; [cur->vc release]; [cur->cv release]; [cur->tv release]; } cur = p; // old records stay: a reply on its way may still use them
  id b = p->box = [stack(1, 8) retain]; [b setBackgroundColor:[C(UIColor) systemGroupedBackgroundColor]]; [b setLayoutMargins:(In){ 14, 16, 8, 16 }]; [b setLayoutMarginsRelativeArrangement:1]; [b setTranslatesAutoresizingMaskIntoConstraints:1]; return p; }
// An app's page: a table of the Preferences framework. The row of buttons takes the place of Delete App.
static id appOf(id specs) { id a = stOf(specs); return a ? [a appIdentifier] : 0; }
// A row of Apple's list of single documents, which are numbered. The list goes with its heading: the folder is among the storage locations.
static BOOL document(id s) { const char *d = [[s identifier] UTF8String]; if (!d || *d++ != '.' || !*d) return 0; for (; *d; ++d) if (*d < '0' || *d > '9') return 0; return 1; }
// Apple's page is changed only where everything used of it is there: names inside iOS differ between versions.
static BOOL has(id o, const char *const *n) { if (!o) return 0; for (; *n; ++n) if (![o respondsToSelector:sel_registerName(*n)]) return 0; return 1; }
static BOOL able(id vc, id specs) { static const char *const page[] = { "table", "specifiers", "removeAllowed", "deleteApp", "demoteApp", "reinstallApp", 0 }, *const app[] = { "appIdentifier", "isDemoted", "isDemotable", "staticSize", 0 }, *const proxy[] = { "bundleURL", "dataContainerURL", "groupContainerURLs", "plugInKitPlugins", "localizedName", 0 };
  id st = stOf(specs), k = C(LSApplicationProxy); return has(vc, page) && has(st, app) && [k respondsToSelector:@selector(applicationProxyForIdentifier:)] && has([k applicationProxyForIdentifier:[st appIdentifier]], proxy); }
static id (*o_specs)(id, SEL); static id h_specs(id me, SEL c) { id l = o_specs(me, c); if (!able(me, l)) return l; if (l && [l isKindOfClass:objc_getClass("NSMutableArray")] && appOf(l)) for (unsigned long i = [l count]; i-- > 1;) { id d = [N(l, i) identifier]; LOGID(d, [N(l, i) cellType]); if (![d isEqualToString:@"Delete App"] && ![d isEqualToString:@"Offload App"] && ![d isEqualToString:@"Reinstall App"]) continue; [l removeObjectAtIndex:i]; if (![N(l, i - 1) cellType]) [l removeObjectAtIndex:--i]; }
  if (l && [l isKindOfClass:objc_getClass("NSMutableArray")] && appOf(l)) for (unsigned long i = [l count]; i-- > 1;) if (document(N(l, i))) { [l removeObjectAtIndex:i]; if (!document(N(l, i - 1)) && ![N(l, i - 1) cellType]) [l removeObjectAtIndex:--i]; } return l; }
static void fit(struct page *p) { double w = [p->tv bounds].w; Sz2 z = [p->box systemLayoutSizeFittingSize:(Sz2){ w, 0 } withHorizontalFittingPriority:1000 verticalFittingPriority:50]; [p->box setFrame:(Rc){ 0, 0, w, z.h }]; [p->tv setTableFooterView:p->box]; }
static void attachApp(id vc) { if (cur && cur->vc == vc) return; if (![vc respondsToSelector:@selector(specifiers)] || !able(vc, [vc specifiers])) return; id t = [vc table], i = appOf([vc specifiers]), x = i ? [C(LSApplicationProxy) applicationProxyForIdentifier:i] : 0; lg("app", i, 0, 0, t != 0); if (!t || !x) return; struct page *p = fresh(vc); p->tv = [t retain]; p->a = lookAt(x); moveOld(p->a); appPage(p); fit(p); measure(p); }
static void attach(id vc) { lg("attach", 0, 0, 0, [[[vc navigationController] viewControllers] count]); if (cur && cur->vc == vc) { cur->stale = 1; return; } id l = [[vc navigationController] viewControllers]; unsigned long n = [l count]; if (n < 2 || N(l, n - 1) != vc) return; static id st, io, sy; if (!st) { st = [word("/System/Library/PreferenceBundles/MobileSlideShowSettings.bundle", @"IPHONE_STORAGE_TITLE", @"Photos") retain]; io = [word("/System/Library/PrivateFrameworks/StorageData.framework", @"CAT_SYSTEM_IOS", @"Localizable") retain]; sy = [word("/System/Library/PrivateFrameworks/StorageData.framework", @"CAT_OTHER", @"Localizable") retain]; }
  id up = titleOf(N(l, n - 2)), t = titleOf(vc); lg("seen", up, t, st, n); if (![up length] || (![up isEqualToString:st] && ![up isEqualToString:@"iPhone Storage"])) return; id cv = list([vc view], 0);  if (!cv || ![t length]) return;
  lg("page", up, t, st, 0); int kind = [t isEqualToString:io] || [t isEqualToString:@"iOS"] ? 1 : [t isEqualToString:sy] || [t isEqualToString:@"System Data"] ? 2 : 0; if (!kind) return;
  struct page *p = fresh(vc); p->cv = [cv retain]; p->base = [cv contentInset].b; id b = p->box;
  if (kind == 1) { id c = card(); struct row *r = &p->r[p->rows++]; row(c, L("Apple Intelligence", "Apple 智能"), 0, @"", @"chevron.right", 0, intelligence, 0, 0, r); long z = 0; id q = models(); for (unsigned long i = 0; i < [q count]; ++i) z += size(N(q, i)); [r->size setText:bytes(z)]; [b addArrangedSubview:c]; }
  else if (kind == 2) { id c = card(), k = card(); row(c, L("Clean System Data", "清理系统数据"), 0, 0, 0, [C(UIColor) systemRedColor], askClean, 0, 0, 0); [b addArrangedSubview:c]; for (int i = 0; i < 15; ++i) if (there(str(sys[i][2]))) folder(p, k, str(sys[i][zh ? 1 : 0]), str(sys[i][2])); folding(b, L("Storage Locations", "存储位置"), k, footer(there(@"/private/var/idroid") ? L("Library includes Caches, and System Databases includes Logs. The total at the top also counts what Android uses on this phone.", "“资源库”包含系统缓存，“系统数据库”包含日志。最上面的总数还算进了 Android 在这台手机上占用的空间。") : L("Library includes Caches, and System Databases includes Logs.", "“资源库”包含系统缓存，“系统数据库”包含日志。"))); }
  [cv addSubview:b]; lg("added", 0, 0, 0, [cv numberOfSections]); p->stale = 1; [cv setNeedsLayout]; measure(p); }
static void again(void *vc) { attach(vc); [(id)vc release]; }
static void (*o_did)(id, SEL, BOOL); static void h_did(id me, SEL c, BOOL a) { o_did(me, c, a); if (!o_specs) { Class k = objc_getClass("STStorageAppDetailController"); Method m = k ? class_getInstanceMethod(k, @selector(specifiers)) : 0; if (m) o_specs = (void *)method_setImplementation(m, h_specs); }
  if (strstr(class_getName(object_getClass(me)), "STStorageAppDetailController")) { attachApp(me); return; } if (!strstr(class_getName(object_getClass(me)), "NavigationStackHostingController")) return; lg(class_getName(object_getClass(me)), 0, 0, 0, a); attach(me); if (!cur || cur->vc != me) { [me retain]; dispatch_after_f(dispatch_time(0, 600000000), dispatch_get_main_queue(), me, again); } }
static void start(void *x) { static int turn; Class k = objc_getClass("UICollectionView"), v = objc_getClass("UIViewController"); if (!k || !v) { if (++turn < 100) dispatch_after_f(dispatch_time(0, 50000000), dispatch_get_main_queue(), 0, start); return; }
  lg("start", 0, 0, 0, 0); zh = [[[C(NSLocale) preferredLanguages] firstObject] hasPrefix:@"zh"]; Method m = class_getInstanceMethod(k, @selector(layoutSubviews)); o_lay = (void *)method_setImplementation(m, h_lay); m = class_getInstanceMethod(v, @selector(viewDidAppear:)); o_did = (void *)method_setImplementation(m, h_did); }
__attribute__((constructor)) static void init(void) {
#ifdef DBG
  dispatch_async_f(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), 0, trial);
#endif
  dispatch_async_f(dispatch_get_main_queue(), 0, start); }
