Subject: eth1394 link fragmentation
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1047682750.1903.212.camel@stevek>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-ovW2lzhd/fUxBfliRYtR"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 14 15:00:04 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

--=-ovW2lzhd/fUxBfliRYtR
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The good news: the attached patch implements link fragmentation in
eth1394.  The bad news: it causes kernel OOPS's and haven't even tried
the fragmentation handling.

I'm posting this now as implemented as I have to work on something else
for a few weeks and I want to get this out in the hopes that someone can
make use of this or could even look at it and maybe find the problem(s)
with it.

I have an OOPS dump from both a PowerPC machine and an x86 machine. 
These OOPS's are very reproducible (just ping the other node) and happen
in the same place each time.  Even though both OOPS's say that the
process is syslogd, I don't believe that there is actually a problem
with that process.  The x86 kernel is a stock 2.4.20 kernel with a
recent linux-2.4 SVN branch of the ieee1394 code.  The PPC kernel is
2.4.21-pre4 from ppckernel.org and the same ieee1394 code as is on the
x86 box.

My guess it that I'm doing something blatantly wrong with sk_buffs, like
freeing it before everyone is done with it, or something like that.

PPC OOPS:
Reading Oops report from the terminal
Oops: kernel access of bad area, sig: 11
NIP: C0032EE8 XER: 20000000 LR: C00AF610 SP: C1C9FD00 REGS: c1c9fc50
TRAP: 0800    Not tainted
Using defaults from ksymoops -t elf32-powerpc -a powerpc:common
MSR: 00009030 EE: 1 PR: 0 FP: 0 ME: 1 IR/DR: 11
TASK = c1c9e000[80] 'syslogd' Last syscall: 102 
last math 00000000 last altivec 00000000
GPR00: C00AF610 C1C9FD00 C1C9E000 0BD30100 00000000 00000000 C02E81B8
00000024 
GPR08: C02E818C C027B9EC 00000A50 00000110 240004E9 1001E880 10010000
10010000 
GPR16: 10010000 10010000 0FFE9CDC 10010000 00009032 01C9FF40 00000000
C00049F4 
GPR24: C0004760 00000000 C1FCB680 C1C9FDC8 00000062 00000000 C02E8160
00000000 
Call backtrace: 
C00F52AC C00AF610 C00AF674 C00AF7F0 C00B1BD0 C00F3C24 C00ABD18 
C00ACD54 C00ACDC8 C00AD55C C00047BC 7FFFF828 10001BE8 0FED5DBC 
00000000 
Warning (Oops_read): Code line not seen, dumping what data is available

>>NIP; c0032ee8 <__free_pages+c/4c>   <=====
Trace; c00f52ac <rpc_call_sync+b4/cc>
Trace; c00af610 <alloc_skb+320/400>
Trace; c00af674 <alloc_skb+384/400>
Trace; c00af7f0 <__kfree_skb+100/114>
Trace; c00b1bd0 <skb_free_datagram+40/50>
Trace; c00f3c24 <ip_rt_ioctl+5a98/6b84>
Trace; c00abd18 <sock_recvmsg+58/77c>
Trace; c00acd54 <sock_create+860/10e4>
Trace; c00acdc8 <sock_create+8d4/10e4>
Trace; c00ad55c <sock_create+1068/10e4>
Trace; c00047bc <set_context+23a8/25d8>
Trace; 7ffff828 Before first symbol
Trace; 10001be8 Before first symbol
Trace; 0fed5dbc Before first symbol
Trace; 00000000 Before first symbol


X86 OOPS:
Unable to handle kernel NULL pointer dereference at virtual address
000000e8
c0130e82
*pde = 00000000
Oops: 0000
CPU:    0
EIP:    0010:[<c0130e82>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00010202
eax: 000000d0   ebx: 00000002   ecx: 000000d0   edx: 00000000
esi: cd733cc0   edi: c81d4080   ebp: 00000049   esp: c81abdf0
ds: 0018   es: 0018   ss: 0018
Process syslogd (pid: 1687, stackpage=c81ab000)
Stack: c0242bdd c81abea8 cd733cc0 00000000 c0242c13 cd733cc0 cd733cc0
cd733cc0 
       c0242d2c cd733cc0 00000000 00000030 cd733cc0 c027f860 cd733cc0
cd733cc0 
       c81abea8 00000049 00000049 000003fe c835d690 c81abe64 c81abf34
c023f4b8 
Call Trace:    [<c0242bdd>] [<c0242c13>] [<c0242d2c>] [<c027f860>]
[<c023f4b8>]
  [<c023f22c>] [<c0240574>] [<c0130ca1>] [<c0130e1c>] [<c0145d51>]
[<c0145cfa>]
  [<c0145fd1>] [<c0240617>] [<c0240d8a>] [<c010733f>]
Code: 8b 40 18 a9 00 40 00 00 75 0a ff 49 14 0f 94 c0 84 c0 75 01 


>>EIP; c0130e82 <__free_pages+2/20>   <=====

>>esi; cd733cc0 <___strtok+d3d1ca0/104c7060>
>>edi; c81d4080 <___strtok+7e72060/104c7060>
>>esp; c81abdf0 <___strtok+7e49dd0/104c7060>

Trace; c0242bdd <alloc_skb+27d/310>
Trace; c0242c13 <alloc_skb+2b3/310>
Trace; c0242d2c <__kfree_skb+bc/110>
Trace; c027f860 <ip_rt_ioctl+5020/8180>
Trace; c023f4b8 <sock_recvmsg+58/770>
Trace; c023f22c <move_addr_to_user+31c/380>
Trace; c0240574 <sock_create+914/1230>
Trace; c0130ca1 <__alloc_pages+41/180>
Trace; c0130e1c <__get_free_pages+3c/40>
Trace; c0145d51 <__pollwait+41/1150>
Trace; c0145cfa <poll_freewait+3a/50>
Trace; c0145fd1 <__pollwait+2c1/1150>
Trace; c0240617 <sock_create+9b7/1230>
Trace; c0240d8a <sock_create+112a/1230>
Trace; c010733f <__up_wakeup+128f/1660>

Code;  c0130e82 <__free_pages+2/20>
00000000 <_EIP>:
Code;  c0130e82 <__free_pages+2/20>   <=====
   0:   8b 40 18                  mov    0x18(%eax),%eax   <=====
Code;  c0130e85 <__free_pages+5/20>
   3:   a9 00 40 00 00            test   $0x4000,%eax
Code;  c0130e8a <__free_pages+a/20>
   8:   75 0a                     jne    14 <_EIP+0x14>
Code;  c0130e8c <__free_pages+c/20>
   a:   ff 49 14                  decl   0x14(%ecx)
Code;  c0130e8f <__free_pages+f/20>
   d:   0f 94 c0                  sete   %al
Code;  c0130e92 <__free_pages+12/20>
  10:   84 c0                     test   %al,%al
Code;  c0130e94 <__free_pages+14/20>
  12:   75 01                     jne    15 <_EIP+0x15>


(In case it wasn't obvious, this should *not* be committed to SVN.)

Thanks in advance for any help anyone can provide.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com

--=-ovW2lzhd/fUxBfliRYtR
Content-Disposition: attachment; filename=link_fragmentation.patch.gz
Content-Type: application/x-gzip; name=link_fragmentation.patch.gz
Content-Transfer-Encoding: base64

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

--=-ovW2lzhd/fUxBfliRYtR--




