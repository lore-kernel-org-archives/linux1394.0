From: Stef <stef@chronozon.artofdns.com>
Subject: Oops on modprobe ohci1394 on 2.6.3-rc2
Message-ID: <20040212021217.GA2898@survivor.hades>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 11 18:21:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hey everyone, sorry to be the bearer of bad
tidings and all that, but, well, the subject
and this says it all :(


Linux survivor.hades 2.6.3-rc2 #2 Wed Feb 11 14:45:00 EST 2004 i686
unknown unknown GNU/Linux

modprobe ohci1394 leads to:

Badness in kobject_get at lib/kobject.c:431
Call Trace:
 [<c0264f06>] kobject_get+0x46/0x50
 [<c02884e8>] get_device+0x18/0x30
 [<c0289173>] bus_for_each_dev+0x63/0xc0
 [<e1d210bd>] nodemgr_node_probe+0x4d/0x130 [ieee1394]
 [<e1d20f50>] nodemgr_probe_ne_cb+0x0/0xa0 [ieee1394]
 [<e1d2154c>] nodemgr_host_thread+0x18c/0x1a0 [ieee1394]
 [<e1d213c0>] nodemgr_host_thread+0x0/0x1a0 [ieee1394]
 [<c0108a19>] kernel_thread_helper+0x5/0xc
  
Unable to handle kernel paging request at virtual address ba24ec83
 printing eip:
ba24ec83
*pde = 00000000
Oops: 0000 [#1]
CPU:    0
EIP:    0060:[<ba24ec83>]    Not tainted
EFLAGS: 00010282
EIP is at 0xba24ec83
eax: ba24ec83   ebx: e1d32784   ecx: d706bf9c   edx: 00000000
esi: e1d20a10   edi: 00000000   ebp: e1d1fd30   esp: d706bf40
ds: 007b   es: 007b   ss: 0068
Process knodemgrd_0 (pid: 2870, threadinfo=d706a000 task=d80b6c80)
Stack: c0264faa e1d32784 e1d32760 e1d32768 e1d326c0 ddc29a08 c0289190
e1d32784
       d706bf9c e1d3270c 00000000 ddc29a00 d706bf9c d88e1358 d706bf9c
e1d210bd
       e1d326c0 ddc29a00 d706bf9c e1d20f50 00000004 e1d32170 d706c000
d88e1358
Call Trace:
 [<c0264faa>] kobject_cleanup+0x9a/0xa0
 [<c0289190>] bus_for_each_dev+0x80/0xc0
 [<e1d210bd>] nodemgr_node_probe+0x4d/0x130 [ieee1394]
 [<e1d20f50>] nodemgr_probe_ne_cb+0x0/0xa0 [ieee1394]
 [<e1d2154c>] nodemgr_host_thread+0x18c/0x1a0 [ieee1394]
 [<e1d213c0>] nodemgr_host_thread+0x0/0x1a0 [ieee1394]
 [<c0108a19>] kernel_thread_helper+0x5/0xc
                                                                                
Code:  Bad EIP value.



and the ksymoops of that is:


ksymoops 2.4.8 on i686 2.6.3-rc2.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.6.3-rc2/ (default)
     -m /boot/System.map-2.6.3-rc2 (default)
 
Error (regular_file): read_ksyms stat /proc/ksyms failed
No modules in ksyms, skipping objects
No ksyms, skipping lsmod
Call Trace:
 [<c0264f06>] kobject_get+0x46/0x50
 [<c02884e8>] get_device+0x18/0x30
 [<c0289173>] bus_for_each_dev+0x63/0xc0
 [<e1d210bd>] nodemgr_node_probe+0x4d/0x130 [ieee1394]
 [<e1d20f50>] nodemgr_probe_ne_cb+0x0/0xa0 [ieee1394]
 [<e1d2154c>] nodemgr_host_thread+0x18c/0x1a0 [ieee1394]
 [<e1d213c0>] nodemgr_host_thread+0x0/0x1a0 [ieee1394]
 [<c0108a19>] kernel_thread_helper+0x5/0xc
Unable to handle kernel paging request at virtual address ba24ec83
ba24ec83
*pde = 00000000
Oops: 0000 [#1]
CPU:    0
EIP:    0060:[<ba24ec83>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00010282
eax: ba24ec83   ebx: e1d32784   ecx: d706bf9c   edx: 00000000
esi: e1d20a10   edi: 00000000   ebp: e1d1fd30   esp: d706bf40
ds: 007b   es: 007b   ss: 0068
Stack: c0264faa e1d32784 e1d32760 e1d32768 e1d326c0 ddc29a08 c0289190
e1d32784
       d706bf9c e1d3270c 00000000 ddc29a00 d706bf9c d88e1358 d706bf9c
e1d210bd
       e1d326c0 ddc29a00 d706bf9c e1d20f50 00000004 e1d32170 d706c000
d88e1358
Call Trace:
 [<c0264faa>] kobject_cleanup+0x9a/0xa0
 [<c0289190>] bus_for_each_dev+0x80/0xc0
 [<e1d210bd>] nodemgr_node_probe+0x4d/0x130 [ieee1394]
 [<e1d20f50>] nodemgr_probe_ne_cb+0x0/0xa0 [ieee1394]
 [<e1d2154c>] nodemgr_host_thread+0x18c/0x1a0 [ieee1394]
 [<e1d213c0>] nodemgr_host_thread+0x0/0x1a0 [ieee1394]
 [<c0108a19>] kernel_thread_helper+0x5/0xc
Code:  Bad EIP value.
 
 
Trace; c0264f06 <kobject_get+46/50>
Trace; c02884e8 <get_device+18/30>
Trace; c0289173 <bus_for_each_dev+63/c0>
Trace; e1d210bd <__crc_xfrm_get_type+329ba2/631034>
Trace; e1d20f50 <__crc_xfrm_get_type+329a35/631034>
Trace; e1d2154c <__crc_xfrm_get_type+32a031/631034>
Trace; e1d213c0 <__crc_xfrm_get_type+329ea5/631034>
Trace; c0108a19 <kernel_thread_helper+5/c>
 
>>EIP; ba24ec83 <__crc_mb_cache_create+4af066/63e52e>   <=====
 
>>eax; ba24ec83 <__crc_mb_cache_create+4af066/63e52e>
>>ebx; e1d32784 <__crc_xfrm_get_type+33b269/631034>
>>ecx; d706bf9c <__crc_tty_unregister_driver+10c31c/85603a>
>>esi; e1d20a10 <__crc_xfrm_get_type+3294f5/631034>
>>ebp; e1d1fd30 <__crc_xfrm_get_type+328815/631034>
>>esp; d706bf40 <__crc_tty_unregister_driver+10c2c0/85603a>
 
Trace; c0264faa <kobject_cleanup+9a/a0>
Trace; c0289190 <bus_for_each_dev+80/c0>
Trace; e1d210bd <__crc_xfrm_get_type+329ba2/631034>
Trace; e1d20f50 <__crc_xfrm_get_type+329a35/631034>
Trace; e1d2154c <__crc_xfrm_get_type+32a031/631034>
Trace; e1d213c0 <__crc_xfrm_get_type+329ea5/631034>
Trace; c0108a19 <kernel_thread_helper+5/c>
 
 

sorry :\
Stef



