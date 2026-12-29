// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
// The preferences service keeps what it read, and writes it back after the file is deleted. So the
// values are taken out through the service itself, and the file is deleted after that.
#pragma once
#include <objc/message.h>
#define PF_(t, ...) ((t (*)(id, SEL, ##__VA_ARGS__))objc_msgSend)
// Takes every value out of one domain; container is nil for the user's own Library. The number of
// values that are still there, -1 if the service cannot be asked.
static int forgetPrefs(id domain, id container) {
  static id (*keys)(id, id, id, id); static void (*set)(id, id, id, id, id, id); static signed char (*sync)(id, id, id, id);
  if (!keys) { void *all = (void *)-2; set = dlsym(all, "_CFPreferencesSetMultipleWithContainer"); sync = dlsym(all, "_CFPreferencesSynchronizeWithContainer"); keys = dlsym(all, "_CFPreferencesCopyKeyListWithContainer"); }
  if (!keys || !set || !sync || !domain) return -1;
  id user = @"kCFPreferencesCurrentUser", any = @"kCFPreferencesAnyHost"; int left = 0;
  sync(domain, user, any, container); id k = keys(domain, user, any, container);
  if (k) { set(0, k, domain, user, any, container); sync(domain, user, any, container); PF_(void)(k, sel_registerName("release")); }
  k = keys(domain, user, any, container); if (k) { left = PF_(unsigned long)(k, sel_registerName("count")); PF_(void)(k, sel_registerName("release")); }
  return left;
}
