Message-Id: <200402291721.i1THL1xf028165@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: nodemgr problems
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 29 09:33:09 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 29 Feb, I wrote:
> At last I had all drives disconnected and
> reconnected one of them. The following line was logged:
> 
> Feb 29 16:42:10 shuttle kernel: ieee1394: sbp2: Node 0-00:1023: Using 36byte inquiry workaround
> 
> But the drive here does not need the inquiry workaround. The
> workaround was needed by another drive that was connected
> earlier! It was triggered by sbp2's sbp2_broken_inquiry_list,
> i.e. sbp2 got a false firmware_revision.
> 
> So it seems nodemgr retains some node states but intermingles
> them during bus topology changes.

After that session and a modprobe -r sbp2, a modprobe -r ohci1394
did not return.

The nodemgr oops I mentioned earlier doesn't occur when I plug
devices without highlevel drivers loaded, it seems. But when I
have one disk attached, sbp2 is loaded and logged in, and i plug
in (or remove) another disk, this happens:

---------------------8<---------------------

Feb 29 17:58:30 shuttle kernel: ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
Feb 29 17:58:30 shuttle kernel: ohci1394: fw-host0: Waking transmit DMA ctx=0
Feb 29 17:58:30 shuttle kernel: ohci1394: fw-host0: IntEvent: 00000001
Feb 29 17:58:30 shuttle kernel: ohci1394: fw-host0: Got reqTxComplete interrupt status=0x00008011
Feb 29 17:58:30 shuttle kernel: ohci1394: fw-host0: Packet sent to node 0 tcode=0xE tLabel=0x00 ack=0x11 spd=0 data=0x00000000 ctx=0
Feb 29 17:58:30 shuttle kernel: Unable to handle kernel NULL pointer dereference at virtual address 00000000
Feb 29 17:58:30 shuttle kernel:  printing eip:
Feb 29 17:58:30 shuttle kernel: e0970c89
Feb 29 17:58:30 shuttle kernel: *pde = 00000000
Feb 29 17:58:30 shuttle kernel: Oops: 0000 [#1]
Feb 29 17:58:30 shuttle kernel: CPU:    0
Feb 29 17:58:30 shuttle kernel: EIP:    0060:[__crc_usb_init_urb+2822579/8432841]    Not tainted
Feb 29 17:58:30 shuttle kernel: EIP:    0060:[<e0970c89>]    Not tainted
Feb 29 17:58:30 shuttle kernel: EFLAGS: 00010287
Feb 29 17:58:30 shuttle kernel: EIP is at __this_module+0x9/0xffffe197 [sd_mod]
Feb 29 17:58:30 shuttle kernel: eax: dfade944   ebx: e0970c80   ecx: 00000000   edx: dfade97c
Feb 29 17:58:30 shuttle kernel: esi: dfade994   edi: e0970bd8   ebp: d7e91f44   esp: d7e91f29
Feb 29 17:58:30 shuttle kernel: ds: 007b   es: 007b   ss: 0068
Feb 29 17:58:30 shuttle kernel: Process knodemgrd_0 (pid: 2896, threadinfo=d7e90000 task=d6b02660)
Feb 29 17:58:30 shuttle kernel: Stack: 00000287 44e099d1 7cdfade9 7cdfade9 c8dfade9 78de7d3c 60de7d3c 9bd7e91f 
Feb 29 17:58:30 shuttle kernel:        44e099d1 b0dfade9 b0de7d3c 50de7d3c 00dd139a 7cdd139a 9bd7e91f 78e099d1 
Feb 29 17:58:30 shuttle kernel:        38de7d3c 38dd139a 58dd139a 07dd1390 9c000000 9bd7e91f 00e099d2 01dd139a 
Feb 29 17:58:30 shuttle kernel: Call Trace:
Feb 29 17:58:30 shuttle kernel: 
Feb 29 17:58:30 shuttle kernel: Code: 1a 31 c0 73 64 5f 6d 6f 64 00 00 00 00 00 00 00 00 00 00 00 


ksymoops 2.4.9 on i686 2.6.3.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.6.3/ (default)
     -m /boot/System.map-2.6.3 (default)

Warning: You did not tell me where to find symbol information.  I will
assume [...]
Error (regular_file): read_ksyms stat /proc/ksyms failed
/usr/bin/ksymoops.real: No such file or directory
No modules in ksyms, skipping objects
No ksyms, skipping lsmod
[...]
Using defaults from ksymoops -t elf32-i386 -a i386
[...]
>>EIP; e0970c89 <__crc_usb_init_urb+2b11b3/80acc9>   <=====

>>eax; dfade944 <__crc_pci_bus_write_config_byte+5c70d/1d40eb>
>>ebx; e0970c80 <__crc_usb_init_urb+2b11aa/80acc9>
>>edx; dfade97c <__crc_pci_bus_write_config_byte+5c745/1d40eb>
>>esi; dfade994 <__crc_pci_bus_write_config_byte+5c75d/1d40eb>
>>edi; e0970bd8 <__crc_usb_init_urb+2b1102/80acc9>
>>ebp; d7e91f44 <__crc_module_refcount+1c347b/73d397>
>>esp; d7e91f29 <__crc_module_refcount+1c3460/73d397>

Code;  e0970c89 <__crc_usb_init_urb+2b11b3/80acc9>
00000000 <_EIP>:
Code;  e0970c89 <__crc_usb_init_urb+2b11b3/80acc9>   <=====
   0:   1a 31                     sbb    (%ecx),%dh   <=====
Code;  e0970c8b <__crc_usb_init_urb+2b11b5/80acc9>
   2:   c0                        (bad)  
Code;  e0970c8c <__crc_usb_init_urb+2b11b6/80acc9>
   3:   73 64                     jae    69 <_EIP+0x69>
Code;  e0970c8e <__crc_usb_init_urb+2b11b8/80acc9>
   5:   5f                        pop    %edi
Code;  e0970c8f <__crc_usb_init_urb+2b11b9/80acc9>
   6:   6d                        insl   (%dx),%es:(%edi)
Code;  e0970c90 <__crc_usb_init_urb+2b11ba/80acc9>
   7:   6f                        outsl  %ds:(%esi),(%dx)
Code;  e0970c91 <__crc_usb_init_urb+2b11bb/80acc9>
   8:   64 00 00                  add    %al,%fs:(%eax)


1 warning and 1 error issued.  Results may not be reliable.

--------------------->8---------------------

Well, the USB core was certainly not actively involved in that.

HTH,
-- 
Stefan Richter
-=====-=-=-- --=- ===-=
http://arcgraph.de/sr/




