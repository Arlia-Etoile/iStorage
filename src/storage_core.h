// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
#pragma once
/* Include before use with _GNU_SOURCE on Linux. All descriptors belong to
   the current operation. The caller supplies a trusted, stable base. */
#ifdef __APPLE__
typedef struct {
    int st_dev; unsigned short st_mode, st_nlink;
    unsigned long st_ino; unsigned uid,gid; int rdev,pad;
    long times[8], st_size, st_blocks; char tail[32];
} sc_stat;
_Static_assert(sizeof(sc_stat)==144 && __builtin_offsetof(sc_stat,st_blocks)==104,"Darwin stat");
typedef struct { unsigned long ino,off; unsigned short rec,nl; unsigned char type; char name[1024]; } sc_entry;
typedef void sc_dir;
extern int open(const char *,int,...),openat(int,const char *,int,...),close(int);
extern int fstat(int,sc_stat *),fstatat(int,const char *,sc_stat *,int),unlinkat(int,const char *,int);
extern void *fdopendir(int);
extern sc_entry *sc_readdir(void *) __asm("_readdir");
extern int closedir(void *), *__error(void);
extern void *malloc(unsigned long),*memcpy(void *,const void *,unsigned long);
extern void free(void *);
extern unsigned long strlen(const char *);
extern int strcmp(const char *,const char *),strncmp(const char *,const char *,unsigned long);
#define SC_ERR (*__error())
#define SC_NO 0x20
#define SC_RM 0x80
#define SC_FILE (0x100|0x1000000)
#define SC_DIR (SC_FILE|0x100000)
#define SC_INO(e) ((e)->ino)
#define SC_NAME(e) ((e)->name)
/* the latest of changed, attributes changed and created: a copy keeps the first */
#define SC_MAX(a,b) ((a)>(b)?(a):(b))
#define SC_TIME(s) SC_MAX(SC_MAX((s)->times[2],(s)->times[4]),(s)->times[6])
#else
#include <sys/stat.h>
#include <fcntl.h>
#include <dirent.h>
#include <errno.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
typedef struct stat sc_stat;
typedef struct dirent sc_entry;
typedef DIR sc_dir;
#define SC_ERR errno
#define sc_readdir readdir
#define SC_NO AT_SYMLINK_NOFOLLOW
#define SC_RM AT_REMOVEDIR
#define SC_FILE (O_NOFOLLOW|O_CLOEXEC)
#define SC_DIR (SC_FILE|O_DIRECTORY)
#define SC_INO(e) ((e)->d_ino)
#define SC_NAME(e) ((e)->d_name)
#define SC_TIME(s) ((s)->st_mtime>(s)->st_ctime?(s)->st_mtime:(s)->st_ctime)
#endif
#define SC_META ".com.apple.mobile_container_manager.metadata.plist"
#define SC_ISDIR(s) (((s).st_mode&0170000)==0040000)
#define SC_LINK(s) (((s).st_mode&0170000)==0120000)
typedef struct sc_node {
    struct sc_node *up;
    int fd;
    const char *name;
    sc_stat st;
} sc_node;
struct sc_item;
typedef struct {
    unsigned failed;
    long freed;
    int (*pick)(const char *,const sc_stat *); /* 0 leave, 1 delete, 2 empty the folder but leave it */
    struct sc_item *(*sift)(sc_node *,struct sc_item *); /* takes out of a listing what has to stay together */
    void (*observed)(int,const char *,void *);
    void *context;
} sc_result;
static inline int sc_valid(const char *p) {
    if (!p) return 0;
    const char *q=p;
    for (int i=0;i<1024;i++) {
        if (p[i] && p[i]!='/') continue;
        long n=p+i-q;
        if (!n || n>255 || (q[0]=='.' && (n==1 || (n==2 && q[1]=='.')))) return 0;
        if (!p[i]) return 1;
        q=p+i+1;
    }
    return 0;
}
static inline int sc_id(const char *p) {
    if (!sc_valid(p)) return 0;
    for (;*p;p++) if (*p=='/') return 0;
    return 1;
}
static inline int sc_standard(const char *n) {
    return !strcmp(n,"Documents") || !strcmp(n,"Library") ||
           !strcmp(n,"SystemData") || !strcmp(n,"tmp");
}
static inline int sc_option(const char *p) {
    if (!sc_valid(p)) return 0;
    const char *n=!strncmp(p,"Documents/",10)?p+10:!strncmp(p,"Library/",8)?p+8:p;
    return sc_id(n) && strcmp(n,SC_META) && (n!=p || !sc_standard(n)) && strcmp(p,"Library/Caches");
}
static inline int sc_same(const sc_stat *a,const sc_stat *b) {
    return a->st_dev==b->st_dev && a->st_ino==b->st_ino &&
           !((a->st_mode^b->st_mode)&0170000);
}
static inline int sc_live(sc_node *n) {
    sc_stat t;
    for (;n->up;n=n->up)
        if (fstatat(n->up->fd,n->name,&t,SC_NO) || !sc_same(&t,&n->st)) return 0;
    return 1;
}
static inline int sc_base(sc_node *b,const char *fixed) {
    *b=(sc_node){.fd=open(fixed,SC_DIR)};
    if (b->fd<0) return 0;
    if (!fstat(b->fd,&b->st)) return 1;
    close(b->fd); return 0;
}
static inline int sc_enter(sc_node *n) {
    sc_stat t;
    if (!SC_ISDIR(n->st) || !sc_live(n)) return 0;
    n->fd=openat(n->up->fd,n->name,SC_DIR);
    if (n->fd<0) return 0;
    if (!fstat(n->fd,&t) && sc_same(&n->st,&t) && sc_live(n)) return 1;
    close(n->fd); return 0;
}
typedef void (*sc_action)(sc_node *,sc_result *,void *);
/* The callback may use the chain only until it returns. */
static inline void sc_path(sc_node *b,const char *rel,int optional,sc_result *r,sc_action fn,void *arg) {
    if (!sc_valid(rel)) { r->failed++; return; }
    char path[1024]; memcpy(path,rel,strlen(rel)+1);
    sc_node *nodes=malloc(96*sizeof *nodes), *p=b;
    if (!nodes) { r->failed++; return; }
    char *s=path;
    for (int i=0;;i++) {
        char *end=s;
        while (*end && *end!='/') end++;
        int last=!*end; *end=0;
        if (i>=96 || !sc_live(p)) { r->failed++; break; }
        sc_node *n=nodes+i;
        *n=(sc_node){.up=p,.name=s,.fd=-1};
        if (fstatat(p->fd,s,&n->st,SC_NO)) {
            if (!optional || SC_ERR!=2) r->failed++;
            break;
        }
        if (n->st.st_dev!=b->st.st_dev) { r->failed++; break; }
        if (last) { fn(n,r,arg); break; }
        if (!sc_enter(n)) { r->failed++; break; }
        p=n; s=end+1;
    }
    while (p!=b) { close(p->fd); p=p->up; }
    free(nodes);
}
typedef struct sc_item {
    struct sc_item *next;
    sc_node n;
    char name[];
} sc_item;
static inline sc_item *sc_list(sc_node *p,sc_result *r) {
    int fd=openat(p->fd,".",SC_DIR);
    sc_dir *d=fd<0?0:fdopendir(fd);
    if (!d) { if (fd>=0) close(fd); r->failed++; return 0; }
    sc_item *head=0;
    for (;;) {
        SC_ERR=0;
        sc_entry *e=sc_readdir(d);
        if (!e) { if (SC_ERR) r->failed++; break; }
        const char *s=SC_NAME(e);
        if (!strcmp(s,".") || !strcmp(s,"..")) continue;
        if (!sc_id(s)) { r->failed++; continue; }
        sc_stat st;
        if (fstatat(p->fd,s,&st,SC_NO) || st.st_dev!=p->st.st_dev ||
            (SC_INO(e) && SC_INO(e)!=st.st_ino)) { r->failed++; continue; }
        sc_item *a=malloc(sizeof *a+strlen(s)+1);
        if (!a) { r->failed++; break; }
        memcpy(a->name,s,strlen(s)+1);
        a->n=(sc_node){p,-1,a->name,st};
        a->next=head; head=a;
    }
    if (closedir(d)) r->failed++;
    return head;
}
enum sc_mode { SC_DATA, SC_CONTENTS, SC_DELETE, SC_CUSTOM, SC_FILTER };
static inline void sc_walk(sc_node *n,sc_result *r,enum sc_mode mode,int depth) {
    if (depth>=96 || !sc_live(n)) { r->failed++; return; }
    int dir=SC_ISDIR(n->st);
    if (mode==SC_DATA && !dir) { r->failed++; return; }
    if (dir) {
        if (!sc_enter(n)) { r->failed++; return; }
        sc_item *a=sc_list(n,r);
        if (r->sift) a=r->sift(n,a);
        while (a) {
            sc_item *next=a->next;
            sc_node *child=&a->n;
            const char *s=child->name;
            int keep=mode==SC_DATA && sc_standard(s);
            if (mode==SC_CONTENTS && !strcmp(n->name,"Library") &&
                (!strcmp(s,"Caches") || !strcmp(s,"Preferences"))) keep=1;
            int take=!strcmp(s,SC_META)?0:r->pick?r->pick(s,&child->st):1;
            if (take && (take!=2 || SC_ISDIR(child->st))) {
                if (r->observed) r->observed(n->fd,s,r->context);
                sc_walk(child,r,take==2?SC_FILTER:keep?SC_CONTENTS:SC_DELETE,depth+1);
            }
            free(a); a=next;
        }
        close(n->fd);
        if (mode!=SC_DELETE) return;
    } else if (mode==SC_FILTER || (mode==SC_CONTENTS && !SC_LINK(n->st))) {
        r->failed++; return;
    }
    if (!strcmp(n->name,SC_META) || !sc_live(n) ||
        unlinkat(n->up->fd,n->name,dir?SC_RM:0)) { if (!dir || !r->pick || (SC_ERR!=66 && SC_ERR!=39)) r->failed++; }
    else if (!dir && n->st.st_nlink==1) r->freed+=n->st.st_blocks*512;
}
static inline void sc_apply(sc_node *n,sc_result *r,void *mode) {
    sc_walk(n,r,*(enum sc_mode *)mode,0);
}
static inline void sc_clean(sc_node *b,const char *rel,enum sc_mode mode,int optional,sc_result *r) {
    if (mode==SC_CUSTOM && !sc_option(rel)) { r->failed++; return; }
    sc_path(b,rel,optional,r,sc_apply,&mode);
}
/* 1 exclusive, 0 shared, negative means membership unknown. */
typedef int (*sc_query)(const char *,void *);
static inline int sc_exclusive(const char *gid,sc_query query,void *ctx) {
    if (!sc_id(gid) || !query || !strcmp(gid,"group.com.apple.FileProvider.LocalStorage")) return 0;
    return query(gid,ctx)==1;
}
