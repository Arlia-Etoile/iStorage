// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
#pragma once
struct pollfd{int fd;short events,revents;}; int poll(struct pollfd*,unsigned,int);
#define POLLIN 1
