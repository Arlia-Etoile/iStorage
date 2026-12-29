// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
#pragma once
#include <stddef.h>
long recv(int,void*,size_t,int),send(int,const void*,size_t,int); int setsockopt(int,int,int,const void*,unsigned);
#define SOL_SOCKET 0xffff
#define SO_NOSIGPIPE 0x1022
