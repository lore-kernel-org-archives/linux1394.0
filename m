Message-Id: <200303102309.h2AN92b9023395@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 2.4.21-pre5 hotplug oops
In-Reply-To: <20030310171213.GA9709@suse.de>
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="669441-1804289383-1047338074=:584"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 10 15:10:10 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>, Olaf Hering <olh@suse.de>

--669441-1804289383-1047338074=:584
Content-Type: TEXT/plain; charset=us-ascii

On 10 Mar, Olaf Hering wrote:
> I got another oops on the momobay reconnect. See attached mail

[He used ohci1394 Rev 758, and a Momobay --- a DViCO CX-1 2.5"
hdd I presume.]

I have the same result here, using ohci1394 Rev 827 from the 2.4
branch in an otherwise pristine 2.4.20 kernel (and I have seen
the symptoms in the past with older 1394 revisions). These oopses
appear more or less regularly when a certain device is added.

I made two observations:

- Of my 4 FireWire devices --- a 3.5" hdd based on a Oxsemi 911
  bridge, a cd-r/w with a LSI bridge, the infamous Momobay CX-1,
  and a 6-port repeater ---, the Momobay seems to be the only one
  to provoke oopses (when it is plugged in with ohci1394
  already loaded, or when ohci1394 is loaded with the drive
  plugged in).

- I have a CardBus host adapter card. The nodemgr seems to be
  more vulnerable if I build the ohci1394 driver as a standalone
  pcmcia-cs client driver, and a bit more stable if I use
  ohci1394 together with kernel-tree pcmcia. However, I did not
  verify this with hard statistical numbers but I rebooted quite
  often... :-)

So it looks like that Momobeast responds in an unexpected way to
the nodemgr's probing, or exhibits a timing that the nodemgr is
not quite comfortable with.

The pcmcia-cs effect (if there is really any) may also be related
to different timing. Or different memory handling...?

If it wasn't for postage cost I would lend you that 2.5" hdd to
stress the nodemgr. Is there a way I can trace what the nodemgr
does?
-- 
Stefan Richter
-=====-=--== --== -=-=-
http://arcgraph.de/sr/

--669441-1804289383-1047338074=:584
Content-Type: TEXT/plain; name=oops
Content-Disposition: attachment; filename=oops

Mar 10 22:20:40 york kernel: cs: cb_alloc(bus 1): vendor 0x1033, device 0x00cd
Mar 10 22:20:40 york cardmgr[172]: socket 0: Western Digital 1394 Adapter
Mar 10 22:20:40 york cardmgr[172]: executing: 'modprobe cb_enabler'
Mar 10 22:20:40 york cardmgr[172]: executing: 'modprobe ohci1394_cb'
Mar 10 22:20:41 york kernel: ohci1394_cb.c 1.13 2002/09/22 (Andreas Tobler)
Mar 10 22:20:41 york cardmgr[172]: executing: './ieee1394 start ohci1394_cb'
Mar 10 22:20:41 york kernel: cs: cb_config(bus 1)
Mar 10 22:20:41 york kernel:   fn 0 bar 1: mem 0x60002000-0x60002fff
Mar 10 22:20:41 york kernel:   fn 0 bar 2: mem 0x60001000-0x600010ff
Mar 10 22:20:41 york kernel:   fn 0 bar 3: mem 0x60000000-0x600000ff
Mar 10 22:20:41 york kernel:   irq 5
Mar 10 22:20:41 york kernel: cs: cb_enable(bus 1)
Mar 10 22:20:41 york kernel:   bridge mem map 0 (flags 0x1): 0x60000000-0x60002fff
Mar 10 22:20:41 york kernel: ohci_attach(device 01:00.0)
Mar 10 22:20:41 york kernel: Trying to free nonexistent resource <60002000-600020ff>
Mar 10 22:20:41 york kernel: ohci1394: $Rev: 827 $ Ben Collins <bcollins@debian.org>
Mar 10 22:20:41 york kernel: ohci1394_0: Unexpected PCI resource length of 9fffe001!
Mar 10 22:20:41 york kernel: ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[5]  MMIO=[60002000-600027ff]  Max Packet=[1024]
Mar 10 22:20:41 york kernel: raw1394: /dev/raw1394 device initialized
Mar 10 22:20:41 york kernel: ieee1394: Host added: Node[00:1023]  GUID[00d0f5200800613d]  [Linux OHCI-1394]
Mar 10 22:20:48 york kernel: ieee1394: Device added: Node[00:1023]  GUID[00a0b80300002142]  [LSI Logic]
Mar 10 22:20:48 york kernel: ieee1394: Node 00:1023 changed to 01:1023
Mar 10 22:20:48 york /etc/hotplug/ieee1394.agent: Modprobe and setup sbp2 for IEEE1394 product 0x00a0b8/0x00609e/0x010483
Mar 10 22:20:49 york kernel: SCSI subsystem driver Revision: 1.00
Mar 10 22:20:50 york kernel: ieee1394: sbp2: Logged into SBP-2 device
Mar 10 22:20:50 york kernel: ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [1024]
Mar 10 22:20:50 york kernel: scsi0 : IEEE-1394 SBP-2 protocol driver (host: ohci1394)
Mar 10 22:20:50 york kernel: $Rev: 792 $ James Goodwin <jamesg@filanet.com>
Mar 10 22:20:50 york kernel: SBP-2 module load options:
Mar 10 22:20:50 york kernel: - Max speed supported: S400
Mar 10 22:20:50 york kernel: - Max sectors per I/O supported: 255
Mar 10 22:20:50 york kernel: - Max outstanding commands supported: 64
Mar 10 22:20:50 york kernel: - Max outstanding commands per lun supported: 1
Mar 10 22:20:50 york kernel: - Serialized I/O (debug): no
Mar 10 22:20:50 york kernel: - Exclusive login: yes
Mar 10 22:20:50 york kernel:   Vendor: TEAC      Model: CD-W516EB         Rev: 1.0A
Mar 10 22:20:50 york kernel:   Type:   CD-ROM                             ANSI SCSI revision: 02
Mar 10 22:21:05 york kernel: ieee1394: sbp2: Node 00:1023: Using 36byte inquiry workaround
Mar 10 22:21:05 york kernel: ieee1394: sbp2: Logged into SBP-2 device
Mar 10 22:21:05 york kernel: ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [1024]
Mar 10 22:21:06 york kernel: ieee1394: Device added: Node[00:1023]  GUID[0001041010004beb]  ["DViCO" ]
Mar 10 22:21:06 york kernel: ieee1394: Node 00:1023 changed to 02:1023
Mar 10 22:21:06 york kernel: ieee1394: sbp2: Reconnected to SBP-2 device
Mar 10 22:21:06 york kernel: ieee1394: sbp2: Node[02:1023]: Max speed [S400] - Max payload [1024]
Mar 10 22:21:06 york kernel: Unable to handle kernel NULL pointer dereference at virtual address 00000000
Mar 10 22:21:06 york kernel:  printing eip:
Mar 10 22:21:06 york kernel: ca8f1737
Mar 10 22:21:06 york kernel: *pde = 00000000
Mar 10 22:21:06 york kernel: Oops: 0000
Mar 10 22:21:06 york kernel: CPU:    0
Mar 10 22:21:06 york kernel: EIP:    0010:[<ca8f1737>]    Not tainted
Mar 10 22:21:06 york kernel: EFLAGS: 00010246
Mar 10 22:21:06 york kernel: eax: 00000000   ebx: 00000000   ecx: c7ffc000   edx: c7fe6000
Mar 10 22:21:06 york kernel: esi: 00000004   edi: c7fe6000   ebp: 00000004   esp: c7ffdfb4
Mar 10 22:21:06 york kernel: ds: 0018   es: 0018   ss: 0018
Mar 10 22:21:06 york kernel: Process knodemgrd (pid: 394, stackpage=c7ffd000)
Mar 10 22:21:06 york kernel: Stack: 00000000 ffffffc3 c7fe610c ca8f17c4 c7fe6000 00000004 c9b209e0 ca8f4c40 
Mar 10 22:21:06 york kernel:        c7ffc24c c967d9e4 ca8f18da c7fe6000 00000f00 c967d964 c9b209e0 c0107150 
Mar 10 22:21:06 york kernel:        c9b209e0 00000078 c9b209e4 
Mar 10 22:21:06 york kernel: Call Trace:    [<ca8f17c4>] [<ca8f4c40>] [<ca8f18da>] [kernel_thread+40/56]
Mar 10 22:21:06 york kernel: 
Mar 10 22:21:06 york kernel: Code: 8b 18 3d 54 4c 8f ca 75 e2 5b 5e 5f c3 55 57 56 53 8b 44 24 
Mar 10 22:21:06 york /etc/hotplug/ieee1394.agent: Modprobe and setup sbp2 for IEEE1394 product 0x000104/0x00609e/0x010483


ksymoops 2.4.5 on i586 2.4.20-pcmcia.  Options used
     -V (default)
     -k /proc/ksyms (specified)
     -l /proc/modules (default)
     -o /lib/modules/2.4.20-pcmcia/ (default)
     -m /usr/src/linux/System.map (default)

Using defaults from ksymoops -t elf32-i386 -a i386

>>EIP; ca8f1737 <[ieee1394]nodemgr_node_probe_cleanup+27/34>   <=====

>>ecx; c7ffc000 <_end+7d6ff08/a63cf08>
>>edx; c7fe6000 <_end+7d59f08/a63cf08>
>>edi; c7fe6000 <_end+7d59f08/a63cf08>
>>esp; c7ffdfb4 <_end+7d71ebc/a63cf08>

Trace; ca8f17c4 <[ieee1394]nodemgr_node_probe+80/88>
Trace; ca8f4c40 <[ieee1394]nodemgr_serialize+0/14>
Trace; ca8f18da <[ieee1394]nodemgr_host_thread+42/8c>

Code;  ca8f1737 <[ieee1394]nodemgr_node_probe_cleanup+27/34>
00000000 <_EIP>:
Code;  ca8f1737 <[ieee1394]nodemgr_node_probe_cleanup+27/34>   <=====
   0:   8b 18                     mov    (%eax),%ebx   <=====
Code;  ca8f1739 <[ieee1394]nodemgr_node_probe_cleanup+29/34>
   2:   3d 54 4c 8f ca            cmp    $0xca8f4c54,%eax
Code;  ca8f173e <[ieee1394]nodemgr_node_probe_cleanup+2e/34>
   7:   75 e2                     jne    ffffffeb <_EIP+0xffffffeb> ca8f1722 <[ieee1394]nodemgr_node_probe_cleanup+12/34>
Code;  ca8f1740 <[ieee1394]nodemgr_node_probe_cleanup+30/34>
   9:   5b                        pop    %ebx
Code;  ca8f1741 <[ieee1394]nodemgr_node_probe_cleanup+31/34>
   a:   5e                        pop    %esi
Code;  ca8f1742 <[ieee1394]nodemgr_node_probe_cleanup+32/34>
   b:   5f                        pop    %edi
Code;  ca8f1743 <[ieee1394]nodemgr_node_probe_cleanup+33/34>
   c:   c3                        ret    
Code;  ca8f1744 <[ieee1394]nodemgr_node_probe+0/88>
   d:   55                        push   %ebp
Code;  ca8f1745 <[ieee1394]nodemgr_node_probe+1/88>
   e:   57                        push   %edi
Code;  ca8f1746 <[ieee1394]nodemgr_node_probe+2/88>
   f:   56                        push   %esi
Code;  ca8f1747 <[ieee1394]nodemgr_node_probe+3/88>
  10:   53                        push   %ebx
Code;  ca8f1748 <[ieee1394]nodemgr_node_probe+4/88>
  11:   8b 44 24 00               mov    0x0(%esp,1),%eax


--669441-1804289383-1047338074=:584--



