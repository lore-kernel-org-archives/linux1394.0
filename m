Message-Id: <200303302223.h2UMNE8w023040@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: nodemgr in linux-2.4 = broken
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1804289383-1049059488=:1576"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 30 14:24:27 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

---1463798016-1804289383-1049059488=:1576
Content-Type: TEXT/plain; charset=us-ascii

On 27 Mar, I wrote:
> [...] I
> have the opportunity to provoke this problem with a certain
> combination of the hardware I have here.

Well, not really. I made a number of tests this weekend and I had
a hard time to reproduce the null pointer dereferences in
nodemgr. Attached is a trace of one of two accidents with rev
829 drivers. I compiled the rev 847 drivers of the linux-2.4
branch after that (the newest I have stored here) and had no
further 'luck'. I run kernel.org's 2.4.20.

The log shows how I inserted an OHCI CardBus adapter with a DViCO
2.5" hdd already attached. nodemgr_node_probe_one() has obviously
been completed for the external node, and then
nodemgr_node_probe_one() was called for the host adapter's node
entry and failed in find_entry_by_guid()... 

I do not understand too much from the nodemgr, but especially
nodemgr_process_root_directory() and nodemgr_process_unit_directory()
look to me like a potential danger for node_list's integrity.
Sometimes I have seen bogus strings in the /proc/bus/ieee1394/devices
part of the DViCO hdd in the past. Do the _process_ functions and
nodemgr_read_text_leaf() have all necessary boundary checks in
place? (That is, not only boundary checks required by the standard
--- if it requires any --- but all checks required to protect kernel
memory from corruption by some defective firmware.)

I think I will proceed with dump_directories() activated.

Another question: nodemgr_node_probe() is called in nodemgr_host_thread().
Is it desired that the nodemgr_serialize mutex was taken down before
this call? If so, how is it achieved?
-- 
Stefan Richter
-=====-=--== --== ====-
http://arcgraph.de/sr/

---1463798016-1804289383-1049059488=:1576
Content-Type: TEXT/plain; name="oops_03.30.14:29-829"
Content-Disposition: attachment; filename="oops_03.30.14:29-829"

Mar 30 14:29:20 york kernel: cs: cb_alloc(bus 1): vendor 0x1033, device 0x00cd
Mar 30 14:29:20 york cardmgr[395]: socket 0: Western Digital 1394 Adapter
Mar 30 14:29:20 york cardmgr[395]: executing: 'modprobe cb_enabler'
Mar 30 14:29:20 york cardmgr[395]: executing: 'modprobe ohci1394_cb'
Mar 30 14:29:21 york kernel: ohci1394_cb.c 1.13 2002/09/22 (Andreas Tobler)
Mar 30 14:29:21 york cardmgr[395]: executing: './ieee1394 start ohci1394_cb'
Mar 30 14:29:21 york kernel: cs: cb_config(bus 1)
Mar 30 14:29:21 york kernel:   fn 0 bar 1: mem 0x60002000-0x60002fff
Mar 30 14:29:21 york kernel:   fn 0 bar 2: mem 0x60001000-0x600010ff
Mar 30 14:29:21 york kernel:   fn 0 bar 3: mem 0x60000000-0x600000ff
Mar 30 14:29:21 york kernel:   irq 5
Mar 30 14:29:21 york kernel: cs: cb_enable(bus 1)
Mar 30 14:29:21 york kernel:   bridge mem map 0 (flags 0x1): 0x60000000-0x60002fff
Mar 30 14:29:21 york kernel: ohci_attach(device 01:00.0)
Mar 30 14:29:21 york kernel: Trying to free nonexistent resource <60002000-600020ff>
Mar 30 14:29:21 york kernel: ohci1394: $Rev: 827 $ Ben Collins <bcollins@debian.org>
Mar 30 14:29:21 york kernel: ohci1394_0: Unexpected PCI resource length of 9fffe001!
Mar 30 14:29:21 york kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[5]  MMIO=[60002000-600027ff]  Max Packet=[1024]
Mar 30 14:29:21 york kernel: raw1394: /dev/raw1394 device initialized
Mar 30 14:29:21 york kernel: spurious 8259A interrupt: IRQ7.
Mar 30 14:29:21 york kernel: ieee1394: Device added: Node[00:1023]  GUID[0001041010004beb]  ["DViCO" ]
Mar 30 14:29:21 york kernel: Unable to handle kernel NULL pointer dereference at virtual address 00000008
Mar 30 14:29:21 york kernel:  printing eip:
Mar 30 14:29:21 york kernel: ca8fe8f0
Mar 30 14:29:21 york kernel: *pde = 00000000
Mar 30 14:29:21 york kernel: Oops: 0000
Mar 30 14:29:21 york kernel: CPU:    0
Mar 30 14:29:21 york kernel: EIP:    0010:[<ca8fe8f0>]    Not tainted
Mar 30 14:29:21 york kernel: EFLAGS: 00010213
Mar 30 14:29:21 york kernel: eax: 00000000   ebx: 0800613d   ecx: 00d0f520   edx: 0800613d
Mar 30 14:29:21 york kernel: esi: 00d0f520   edi: 0000ffc1   ebp: 00000002   esp: c7d3df8c
Mar 30 14:29:21 york kernel: ds: 0018   es: 0018   ss: 0018
Mar 30 14:29:21 york kernel: Process knodemgrd (pid: 673, stackpage=c7d3d000)
Mar 30 14:29:21 york kernel: Stack: ca8ff6cc 0800613d 00d0f520 00000001 ffffffc2 c87ce104 00000002 04046607 
Mar 30 14:29:21 york kernel:        31333934 e0009002 00d0f520 0800613d ca8ff7a9 c87ce000 0000ffc1 00000002 
Mar 30 14:29:21 york kernel:        c93d5e60 ca902c58 c7d3c24c c8f939e4 ca8ff8da c87ce000 00000f00 c8f93964 
Mar 30 14:29:21 york kernel: Call Trace:    [<ca8ff6cc>] [<ca8ff7a9>] [<ca902c58>] [<ca8ff8da>] [kernel_thread+24/56]
Mar 30 14:29:21 york kernel: 
Mar 30 14:29:21 york kernel: Code: 39 50 08 75 05 39 48 0c 74 0b 8b 00 3d 6c 2c 90 ca 75 ed 31 
Mar 30 14:29:22 york kernel:  <6>SCSI subsystem driver Revision: 1.00


ksymoops 2.4.8 on i586 2.4.20-pcmcia.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.4.20-pcmcia/ (default)
     -m /usr/src/linux-2.4.20-pcmcia/System.map (specified)

Mar 30 14:29:21 york kernel: cs: cb_enable(bus 1)
Mar 30 14:29:21 york kernel: Unable to handle kernel NULL pointer dereference at virtual address 00000008
Mar 30 14:29:21 york kernel: ca8fe8f0
Mar 30 14:29:21 york kernel: *pde = 00000000
Mar 30 14:29:21 york kernel: Oops: 0000
Mar 30 14:29:21 york kernel: CPU:    0
Mar 30 14:29:21 york kernel: EIP:    0010:[<ca8fe8f0>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
Mar 30 14:29:21 york kernel: EFLAGS: 00010213
Mar 30 14:29:21 york kernel: eax: 00000000   ebx: 0800613d   ecx: 00d0f520   edx: 0800613d
Mar 30 14:29:21 york kernel: esi: 00d0f520   edi: 0000ffc1   ebp: 00000002   esp: c7d3df8c
Mar 30 14:29:21 york kernel: ds: 0018   es: 0018   ss: 0018
Mar 30 14:29:21 york kernel: Process knodemgrd (pid: 673, stackpage=c7d3d000)
Mar 30 14:29:21 york kernel: Stack: ca8ff6cc 0800613d 00d0f520 00000001 ffffffc2 c87ce104 00000002 04046607 
Mar 30 14:29:21 york kernel:        31333934 e0009002 00d0f520 0800613d ca8ff7a9 c87ce000 0000ffc1 00000002 
Mar 30 14:29:21 york kernel:        c93d5e60 ca902c58 c7d3c24c c8f939e4 ca8ff8da c87ce000 00000f00 c8f93964 
Mar 30 14:29:21 york kernel: Call Trace:    [<ca8ff6cc>] [<ca8ff7a9>] [<ca902c58>] [<ca8ff8da>] [kernel_thread+24/56]
Mar 30 14:29:21 york kernel: Code: 39 50 08 75 05 39 48 0c 74 0b 8b 00 3d 6c 2c 90 ca 75 ed 31 


>>EIP; ca8fe8f0 <[ieee1394]find_entry_by_guid+18/30>   <=====

>>esp; c7d3df8c <_end+7ab1cb8/a639d2c>

Trace; ca8ff6cc <[ieee1394]nodemgr_node_probe_one+78/bc>
Trace; ca8ff7a9 <[ieee1394]nodemgr_node_probe+65/88>
Trace; ca902c58 <[ieee1394]nodemgr_serialize+0/14>
Trace; ca8ff8da <[ieee1394]nodemgr_host_thread+42/8c>

Code;  ca8fe8f0 <[ieee1394]find_entry_by_guid+18/30>
00000000 <_EIP>:
Code;  ca8fe8f0 <[ieee1394]find_entry_by_guid+18/30>   <=====
   0:   39 50 08                  cmp    %edx,0x8(%eax)   <=====
Code;  ca8fe8f3 <[ieee1394]find_entry_by_guid+1b/30>
   3:   75 05                     jne    a <_EIP+0xa> ca8fe8fa <[ieee1394]find_entry_by_guid+22/30>
Code;  ca8fe8f5 <[ieee1394]find_entry_by_guid+1d/30>
   5:   39 48 0c                  cmp    %ecx,0xc(%eax)
Code;  ca8fe8f8 <[ieee1394]find_entry_by_guid+20/30>
   8:   74 0b                     je     15 <_EIP+0x15> ca8fe905 <[ieee1394]find_entry_by_guid+2d/30>
Code;  ca8fe8fa <[ieee1394]find_entry_by_guid+22/30>
   a:   8b 00                     mov    (%eax),%eax
Code;  ca8fe8fc <[ieee1394]find_entry_by_guid+24/30>
   c:   3d 6c 2c 90 ca            cmp    $0xca902c6c,%eax
Code;  ca8fe901 <[ieee1394]find_entry_by_guid+29/30>
  11:   75 ed                     jne    0 <_EIP>
Code;  ca8fe903 <[ieee1394]find_entry_by_guid+2b/30>
  13:   31 00                     xor    %eax,(%eax)


---1463798016-1804289383-1049059488=:1576--



