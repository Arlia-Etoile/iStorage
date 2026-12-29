// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
#pragma once
typedef unsigned mach_port_t; typedef int kern_return_t;
typedef struct { unsigned msgh_bits, msgh_size; mach_port_t msgh_remote_port, msgh_local_port, msgh_voucher_port; int msgh_id; } mach_msg_header_t;
#define MACH_MSGH_BITS(r,l) ((r)|((l)<<8))
#define MACH_MSG_TYPE_COPY_SEND 19
#define MACH_SEND_MSG 1
#define MACH_SEND_TIMEOUT 16
#define MACH_PORT_NULL 0
extern mach_port_t bootstrap_port, mach_task_self_;
#define mach_task_self() mach_task_self_
int mach_msg(mach_msg_header_t*,int,unsigned,unsigned,mach_port_t,unsigned,mach_port_t); int mach_port_deallocate(mach_port_t,mach_port_t);
