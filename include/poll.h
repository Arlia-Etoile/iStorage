// SPDX-License-Identifier: GPL-3.0-or-later
#pragma once
struct pollfd{int fd;short events,revents;}; int poll(struct pollfd*,unsigned,int);
#define POLLIN 1
